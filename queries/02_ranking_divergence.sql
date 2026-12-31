-- ============================================================================
-- 02_ranking_divergence.sql
-- Sumlator DuckDB Cookbook — Multi-Source Web Ranking Divergence (9 Sources)
--
-- Datasets (CC BY 4.0, queried live over HTTPS via DuckDB httpfs):
--   1. multisource-web-ranking-divergence-19m-2026-12.parquet (19.39M apex domains)
--   2. top-100k-rankings.parquet (8-source RRF consensus Top 100K)
--
-- Run: duckdb < queries/02_ranking_divergence.sql
-- Explore live: https://sumlator.com/reports | https://sumlator.com/datasets
-- ============================================================================

INSTALL httpfs;
LOAD httpfs;

-- 2A. Pairwise Divergence Among 9 Global Ranking Sources at Top-100K
SELECT
    source_a,
    source_b,
    methodology_a,
    methodology_b,
    intersection_count,
    ROUND(jaccard_pct, 2) AS jaccard_pct,
    ROUND(overlap_coeff_pct, 2) AS overlap_pct,
    ROUND(spearman_rho, 3) AS spearman_rho,
    median_abs_rank_gap
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/multisource-web-ranking-divergence-19m-2026-12.parquet')
WHERE record_type = 'pairwise_divergence'
  AND tier = 'top_100k'
ORDER BY jaccard_pct DESC
LIMIT 15;

-- 2B. Multi-Source Consensus Distribution (How Many Sources Agree at Top-100K?)
SELECT
    cohort_key AS sources_agreeing,
    count_a AS domain_count,
    ROUND(a_in_b_pct, 2) AS share_of_union_pct,
    ROUND(crawled_reachable_pct, 2) AS reachable_pct,
    ROUND(hsts_pct, 2) AS hsts_pct,
    ROUND(csp_pct, 2) AS csp_pct,
    ROUND(security_grade_a_pct, 2) AS grade_a_pct
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/multisource-web-ranking-divergence-19m-2026-12.parquet')
WHERE record_type = 'consensus_distribution'
  AND tier = 'top_100k'
ORDER BY CAST(regexp_extract(cohort_key, '([0-9]+)', 1) AS INT) DESC;

-- 2C. TLD Methodology Bias: Browser Traffic (CrUX) vs DNS Resolver vs Backlinks
SELECT
    cohort_key AS tld,
    count_a AS top100k_union_domains,
    ROUND(crux_share_pct, 2) AS crux_pct,
    ROUND(cf_radar_share_pct, 2) AS cf_radar_pct,
    ROUND(majestic_share_pct, 2) AS majestic_pct,
    ROUND(browser_vs_dns_ratio, 2) AS browser_vs_dns,
    ROUND(browser_vs_backlink_ratio, 2) AS browser_vs_backlink
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/multisource-web-ranking-divergence-19m-2026-12.parquet')
WHERE record_type = 'tld_source_bias'
  AND count_a >= 500
ORDER BY browser_vs_dns_ratio DESC NULLS LAST
LIMIT 15;

-- 2D. Top 15 Global Consensus Domains Across All 8 Ranked Sources in Top-100K
SELECT
    global_rank,
    domain,
    tld,
    primary_country,
    crux_rank,
    cf_radar_rank,
    tranco_rank,
    majestic_rank,
    ROUND(pagerank, 2) AS pagerank
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/top-100k-rankings.parquet')
ORDER BY global_rank ASC
LIMIT 15;
