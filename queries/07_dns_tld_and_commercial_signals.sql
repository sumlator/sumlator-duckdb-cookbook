-- ============================================================================
-- 07_dns_tld_and_commercial_signals.sql
-- Sumlator DuckDB Cookbook — DNS/CA Ecosystems, 80-TLD Economy & Commercial Tech
--
-- Datasets (CC BY 4.0, queried live over HTTPS via DuckDB httpfs):
--   1. dns-email-ca-ecosystems-6m-2026-12.parquet
--   2. tld-economy-and-security-19m-2026-12.parquet
--   3. payments-analytics-cmp-and-b2b-6m-2026-12.parquet
--   4. category-and-ownership-clusters-summary-2026-12.parquet
--   5. top-100k-rankings.parquet + top-100k-tech-stack.parquet (live join!)
--
-- Run: duckdb < queries/07_dns_tld_and_commercial_signals.sql
-- Explore live: https://sumlator.com/datasets | https://sumlator.com/explorer
-- ============================================================================

INSTALL httpfs;
LOAD httpfs;

-- 7A. Highest Enterprise-Skew DNS, Email & TLS CA Providers (Top-10K vs All 6M)
SELECT
    ecosystem,
    name,
    all_count,
    ROUND(all_pct, 2) AS all_pct,
    ROUND(top_10k_pct, 2) AS top_10k_pct,
    ROUND(top_10k_vs_all_ratio, 2) AS enterprise_skew_x
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/dns-email-ca-ecosystems-6m-2026-12.parquet')
WHERE ecosystem IN ('dns_provider', 'email_provider', 'ca_issuer')
  AND top_10k_count >= 50
ORDER BY top_10k_vs_all_ratio DESC
LIMIT 15;

-- 7B. Top 15 TLDs by Elite Density (Share of Ranked Domains in Global Top 100K)
SELECT
    tld,
    tld_class,
    ranked_domains,
    top_100k_domains,
    ROUND(elite_density_top_100k_pct, 2) AS top100k_density_pct,
    ROUND(security_maturity_index, 2) AS sec_index,
    ROUND(dmarc_pct, 2) AS dmarc_pct,
    ROUND(http3_pct, 2) AS http3_pct
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/tld-economy-and-security-19m-2026-12.parquet')
WHERE ranked_domains >= 25000
ORDER BY elite_density_top_100k_pct DESC
LIMIT 15;

-- 7C. Top Payment & Cookie Consent CMP Tools at Top-10K Tier
SELECT
    category,
    name,
    adopted_sites,
    ROUND(adoption_pct, 2) AS top10k_adoption_pct,
    ROUND(top_10k_vs_all_ratio, 2) AS top10k_vs_all_x,
    ROUND(cooccurs_ga_or_gtm_pct, 1) AS with_ga_gtm_pct
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/payments-analytics-cmp-and-b2b-6m-2026-12.parquet')
WHERE rank_tier = 'top_10k'
  AND category IN ('payments', 'cookie_cmp')
ORDER BY adoption_pct DESC
LIMIT 15;

-- 7D. Brand Ownership Signal Cluster Precision (Shared Identifiers Across 4.67M Domains)
SELECT
    name AS ownership_signal,
    distinct_domains,
    distinct_identifiers,
    shared_identifiers_2plus,
    ROUND(shared_identifier_pct, 2) AS multi_domain_share_pct,
    ROUND(avg_confidence, 2) AS avg_confidence
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/category-and-ownership-clusters-summary-2026-12.parquet')
WHERE record_type = 'ownership_signal_type'
ORDER BY distinct_domains DESC
LIMIT 10;

-- 7E. Live Cross-Dataset Join: Top-10K CDN Providers Ranked by Volume, IPv6, DMARC & Grade A
SELECT
    t.cdn_provider,
    COUNT(*) AS top10k_sites,
    MEDIAN(r.global_rank)::INT AS median_rank,
    ROUND(100.0 * AVG(CASE WHEN t.has_ipv6 THEN 1 ELSE 0 END), 1) AS ipv6_pct,
    ROUND(100.0 * AVG(CASE WHEN t.has_dmarc THEN 1 ELSE 0 END), 1) AS dmarc_pct,
    ROUND(100.0 * AVG(CASE WHEN t.security_grade IN ('A+', 'A') THEN 1 ELSE 0 END), 1) AS grade_a_pct,
    ROUND(MEDIAN(t.ttfb_ms), 0) AS median_ttfb_ms
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/top-100k-rankings.parquet') r
JOIN read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/top-100k-tech-stack.parquet') t
  USING (domain)
WHERE r.global_rank <= 10000
  AND t.cdn_provider IS NOT NULL
  AND t.cdn_provider <> ''
GROUP BY t.cdn_provider
HAVING COUNT(*) >= 50
ORDER BY top10k_sites DESC
LIMIT 10;
