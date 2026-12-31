-- ============================================================================
-- 05_cve_exposure.sql
-- Sumlator DuckDB Cookbook — Aggregate Web CVE Telemetry & OS-Backport Noise
--
-- Dataset (CC BY 4.0, queried live over HTTPS via DuckDB httpfs):
--   1. web-cve-exposure-aggregate-2026-12.parquet (1,491 active CVEs, aggregate only)
--
-- Methodology Note: Strictly aggregate counts — zero per-CVE target domain lists.
-- Separates `high` confidence (versioned client/app fingerprints) from `advisory`
-- (OS-packaged servers like Apache/OpenSSH/OpenSSL where distro backports apply).
--
-- Run: duckdb < queries/05_cve_exposure.sql
-- Explore live: https://sumlator.com/cve | https://sumlator.com/datasets
-- ============================================================================

INSTALL httpfs;
LOAD httpfs;

-- 5A. High-Confidence vs OS-Backport Advisory Noise Split
SELECT
    confidence_tier,
    COUNT(*) AS cve_count,
    SUM(CASE WHEN is_kev THEN 1 ELSE 0 END) AS cisa_kev_count,
    SUM(affected_sites) AS aggregate_site_exposures,
    ROUND(AVG(cvss_score), 2) AS avg_cvss,
    ROUND(AVG(epss_score) * 100, 2) AS avg_epss_pct
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/web-cve-exposure-aggregate-2026-12.parquet')
GROUP BY confidence_tier
ORDER BY cve_count DESC;

-- 5B. Top 15 CISA KEV Web CVEs (High-Confidence Only, Ranked by Affected Sites)
SELECT
    cve_id,
    tech_slug,
    affected_sites,
    top_rank_count AS top_100k_sites,
    ROUND(cvss_score, 1) AS cvss,
    ROUND(epss_score * 100, 2) AS epss_pct,
    kev_date_added,
    LEFT(title, 65) AS short_title
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/web-cve-exposure-aggregate-2026-12.parquet')
WHERE confidence_tier = 'high'
  AND is_kev = TRUE
ORDER BY affected_sites DESC
LIMIT 15;

-- 5C. Top 15 Technologies by Distinct High-Confidence CVEs & Peak Exposure
SELECT
    tech_slug,
    COUNT(*) AS distinct_cves,
    SUM(CASE WHEN is_kev THEN 1 ELSE 0 END) AS kev_cves,
    MAX(affected_sites) AS peak_single_cve_sites,
    ROUND(MAX(cvss_score), 1) AS max_cvss,
    ROUND(MAX(epss_score) * 100, 2) AS max_epss_pct
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/web-cve-exposure-aggregate-2026-12.parquet')
WHERE confidence_tier = 'high'
GROUP BY tech_slug
ORDER BY peak_single_cve_sites DESC
LIMIT 15;
