-- ============================================================================
-- 08_infra_spof_and_gdpr_privacy.sql
-- Sumlator DuckDB Cookbook — 4-Layer Infra SPOF Concentration & GDPR Privacy
--
-- Datasets (CC BY 4.0, queried live over HTTPS via DuckDB httpfs):
--   1. infra-spof-concentration-6m-2026-12.parquet (Dataset #19, 6.58M DNS)
--   2. gdpr-cmp-analytics-adtech-density-4m-2026-12.parquet (Dataset #20, 4.37M)
--   Also mirrored live on Hugging Face Hub via hf://datasets/sumlator/...
--
-- Run: duckdb < queries/08_infra_spof_and_gdpr_privacy.sql
-- Explore live: https://sumlator.com/datasets | https://huggingface.co/sumlator
-- ============================================================================

INSTALL httpfs;
LOAD httpfs;

-- 8A. Top 15 Most Concentrated Industries Across 4 Independent Web Infra Layers
SELECT
    cohort_key AS industry,
    total_dns_domains,
    ROUND(mean_4layer_hhi, 0) AS mean_4layer_hhi,
    ROUND(cf_dns_and_host_spof_pct, 1) AS cf_dual_spof_pct,
    ROUND(email_m365_pct, 1) AS m365_pct,
    ROUND(email_gws_pct, 1) AS gws_pct,
    ROUND(big4_any_layer_all4_pct, 1) AS big4_any_pct
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/infra-spof-concentration-6m-2026-12.parquet')
WHERE record_type = 'industry_spof'
ORDER BY mean_4layer_hhi DESC
LIMIT 15;

-- 8B. National Zero-Big-4 Infrastructure Sovereignty (DORA Resilience Lens, 40 Countries)
SELECT
    cohort_key AS country,
    total_dns_domains,
    all4_classified_n,
    ROUND(zero_big4_sovereign_all4_pct, 1) AS zero_big4_pct,
    ROUND(big4_any_layer_all4_pct, 1) AS big4_any_pct,
    ROUND(cf_dns_and_host_spof_pct, 1) AS cf_dual_spof_pct,
    ROUND(email_m365_pct, 1) AS m365_pct
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/infra-spof-concentration-6m-2026-12.parquet')
WHERE record_type = 'country_spof'
ORDER BY zero_big4_sovereign_all4_pct DESC
LIMIT 15;

-- 8C. Global GDPR Cookie CMP & Privacy-First Analytics Adoption (40 Countries, 4.37M Sites)
SELECT
    cohort_key AS country,
    jurisdiction_group,
    reachable_sites,
    ROUND(any_cmp_pct, 2) AS cmp_pct,
    top_cmp_vendor,
    ROUND(privacy_first_analytics_pct, 2) AS privacy_analytics_pct,
    ROUND(cmp_with_raw_ga_gtm_pct, 1) AS cmp_raw_ga_gtm_pct
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/gdpr-cmp-analytics-adtech-density-4m-2026-12.parquet')
WHERE record_type = 'country_privacy_index'
ORDER BY any_cmp_pct DESC
LIMIT 15;

-- 8D. Direct Hugging Face Hub Mirror (hf://): Programmatic SSP & Ad-Tech Density by Industry
SELECT
    cohort_key AS industry,
    reachable_sites,
    ROUND(any_ad_network_pct, 2) AS ad_net_pct,
    ROUND(programmatic_ssp_pct, 2) AS ssp_pct,
    ROUND(privacy_first_analytics_pct, 2) AS privacy_analytics_pct,
    ROUND(median_page_kb, 1) AS median_page_kb
FROM read_parquet('hf://datasets/sumlator/sumlator-open-web-datasets/data/gdpr-cmp-analytics-adtech-density-4m-2026-12.parquet')
WHERE record_type = 'industry_tracker_density'
ORDER BY programmatic_ssp_pct DESC
LIMIT 15;
