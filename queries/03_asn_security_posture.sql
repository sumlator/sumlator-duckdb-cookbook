-- ============================================================================
-- 03_asn_security_posture.sql
-- Sumlator DuckDB Cookbook — Hosting Provider & ASN Security Posture + HHI
--
-- Datasets (CC BY 4.0, queried live over HTTPS via DuckDB httpfs):
--   1. hosting-asn-security-posture-6m-2026-12.parquet (Top 500 ASNs, 3.43M sites)
--   2. web-centralization-cloud-asn-6m-2026-12.parquet (CR/HHI & Sovereignty)
--
-- Run: duckdb < queries/03_asn_security_posture.sql
-- Explore live: https://sumlator.com/datasets | https://sumlator.com/explorer
-- ============================================================================

INSTALL httpfs;
LOAD httpfs;

-- 3A. Security Posture by Infrastructure Provider Group (Weighted by Crawled Sites)
SELECT
    provider_group,
    COUNT(*) AS asn_count,
    SUM(domains_crawled) AS total_sites,
    ROUND(SUM(hsts_pct * domains_crawled) / SUM(domains_crawled), 2) AS w_hsts_pct,
    ROUND(SUM(csp_pct * domains_crawled) / SUM(domains_crawled), 2) AS w_csp_pct,
    ROUND(SUM(http3_pct * domains_crawled) / SUM(domains_crawled), 2) AS w_http3_pct,
    ROUND(SUM(ipv6_pct * domains_crawled) / SUM(domains_crawled), 2) AS w_ipv6_pct,
    ROUND(SUM(dmarc_pct * domains_crawled) / SUM(domains_crawled), 2) AS w_dmarc_pct,
    ROUND(SUM(security_index_score * domains_crawled) / SUM(domains_crawled), 2) AS w_sec_index
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/hosting-asn-security-posture-6m-2026-12.parquet')
GROUP BY provider_group
ORDER BY w_sec_index DESC;

-- 3B. Top 15 Highest-Security Major ASNs (>= 5,000 Reachable Sites)
SELECT
    asn,
    asn_name,
    asn_country,
    provider_group,
    domains_crawled,
    ROUND(security_index_score, 2) AS sec_index,
    ROUND(grade_a_pct, 2) AS grade_a_pct,
    ROUND(hsts_pct, 2) AS hsts_pct,
    ROUND(http3_pct, 2) AS http3_pct,
    ROUND(ipv6_pct, 2) AS ipv6_pct
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/hosting-asn-security-posture-6m-2026-12.parquet')
WHERE domains_crawled >= 5000
ORDER BY security_index_score DESC
LIMIT 15;

-- 3C. Web Centralization (CR1, CR3, CR5, CR10, HHI) by Rank Tier
SELECT
    record_type,
    rank_tier,
    total_sites,
    ROUND(cr1_pct, 2) AS cr1_pct,
    ROUND(cr3_pct, 2) AS cr3_pct,
    ROUND(cr5_pct, 2) AS cr5_pct,
    ROUND(cr10_pct, 2) AS cr10_pct,
    ROUND(hhi_index, 1) AS hhi_index
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/web-centralization-cloud-asn-6m-2026-12.parquet')
WHERE record_type IN ('asn_concentration', 'hosting_concentration')
ORDER BY record_type, total_sites ASC;
