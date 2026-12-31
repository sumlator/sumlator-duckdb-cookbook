-- ============================================================================
-- 01_security_cliff.sql
-- Sumlator DuckDB Cookbook — The Global Web Security Cliff
--
-- Datasets (CC BY 4.0, queried live over HTTPS via DuckDB httpfs):
--   1. security-headers-and-email-auth.parquet
--   2. modern-web-protocols-and-frameworks-6m-2026-12.parquet
--   3. country-web-security-and-stack-index-2026-12.parquet
--
-- Run: duckdb < queries/01_security_cliff.sql
-- Explore live: https://sumlator.com/datasets | https://sumlator.com/explorer
-- ============================================================================

INSTALL httpfs;
LOAD httpfs;

-- 1A. Security Header & Email Auth Cliff: Top-1K vs Top-10K vs Top-100K vs All
SELECT
    signal,
    MAX(CASE WHEN segment = 'top_1k'   THEN ROUND(present_pct, 2) END) AS top_1k_pct,
    MAX(CASE WHEN segment = 'top_10k'  THEN ROUND(present_pct, 2) END) AS top_10k_pct,
    MAX(CASE WHEN segment = 'top_100k' THEN ROUND(present_pct, 2) END) AS top_100k_pct,
    MAX(CASE WHEN segment = 'all'      THEN ROUND(present_pct, 2) END) AS all_web_pct,
    ROUND(
        MAX(CASE WHEN segment = 'top_1k' THEN present_pct END)
        - MAX(CASE WHEN segment = 'all'  THEN present_pct END),
        2
    ) AS top1k_minus_all_pp
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/security-headers-and-email-auth.parquet')
WHERE signal IN ('hsts', 'csp', 'dmarc', 'spf', 'dnssec', 'caa', 'ipv6', 'x_frame_options', 'permissions_policy', 'grade_a_plus', 'grade_a', 'grade_f')
GROUP BY signal
ORDER BY top1k_minus_all_pp DESC NULLS LAST;

-- 1B. Modern Transport & Security Protocols Enterprise Skew (Top-1K vs All)
SELECT
    category,
    name,
    MAX(CASE WHEN rank_tier = 'top_1k'  THEN ROUND(adoption_pct, 2) END) AS top_1k_pct,
    MAX(CASE WHEN rank_tier = 'top_10k' THEN ROUND(adoption_pct, 2) END) AS top_10k_pct,
    MAX(CASE WHEN rank_tier = 'all'     THEN ROUND(adoption_pct, 2) END) AS all_web_pct,
    ROUND(MAX(top_1k_vs_all_ratio), 2) AS top_1k_vs_all_ratio
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/modern-web-protocols-and-frameworks-6m-2026-12.parquet')
WHERE category IN ('transport_protocol', 'security_protocol', 'dns_security')
GROUP BY category, name
ORDER BY top_1k_vs_all_ratio DESC NULLS LAST
LIMIT 15;

-- 1C. Top 12 Countries by Web Security Maturity Index (64-Country Benchmark)
SELECT
    country_code,
    country_name,
    region,
    graded_sites,
    ROUND(security_maturity_index, 2) AS sec_index,
    ROUND(grade_a_or_aplus_pct, 2) AS grade_a_pct,
    ROUND(hsts_pct, 2) AS hsts_pct,
    ROUND(csp_pct, 2) AS csp_pct,
    ROUND(dmarc_pct, 2) AS dmarc_pct,
    ROUND(http3_pct, 2) AS http3_pct
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/country-web-security-and-stack-index-2026-12.parquet')
ORDER BY security_maturity_index DESC
LIMIT 12;
