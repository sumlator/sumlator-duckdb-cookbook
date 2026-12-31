-- ============================================================================
-- 06_tech_stack_gravity_and_migrations.sql
-- Sumlator DuckDB Cookbook — Tech Stack Co-Occurrence Gravity & Migrations
--
-- Datasets (CC BY 4.0, queried live over HTTPS via DuckDB httpfs):
--   1. web-tech-cooccurrence-gravity-4m-2026-12.parquet (Top 500 pairs, 4.26M sites)
--   2. ecommerce-cms-and-migrations-6m-2026-12.parquet (CMS tiers & migrations)
--   3. web-tech-stack-and-security-posture-6m-2026-12.parquet (6.6M stack security)
--
-- Run: duckdb < queries/06_tech_stack_gravity_and_migrations.sql
-- Explore live: https://sumlator.com/explorer | https://sumlator.com/datasets
-- ============================================================================

INSTALL httpfs;
LOAD httpfs;

-- 6A. Top 15 Organic Tech Stack Pairings by Lift (Excluding Bundled Defaults)
SELECT
    pair_rank,
    tech_a_name || ' + ' || tech_b_name AS stack_pair,
    layer_pair,
    cooccurrence_sites,
    ROUND(lift, 2) AS lift,
    ROUND(jaccard_pct, 2) AS jaccard_pct,
    ROUND(hsts_pct, 1) AS hsts_pct,
    ROUND(http3_pct, 1) AS http3_pct
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/web-tech-cooccurrence-gravity-4m-2026-12.parquet')
WHERE signal_class = 'organic_stack_pairing'
  AND cooccurrence_sites >= 10000
ORDER BY lift DESC
LIMIT 15;

-- 6B. Longitudinal Platform Migrations (Net Winners & Retention)
SELECT
    group_category,
    name,
    mig_before_sites,
    mig_after_sites,
    mig_joined_sites,
    mig_left_sites,
    mig_net_change,
    ROUND(mig_retention_pct, 2) AS retention_pct
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/ecommerce-cms-and-migrations-6m-2026-12.parquet')
WHERE record_type = 'longitudinal_migration'
ORDER BY mig_net_change DESC
LIMIT 15;

-- 6C. Highest Security Grade (A/A+) Tech Stacks (>= 10,000 Graded Sites)
SELECT
    tech_name,
    category,
    graded_sites,
    ROUND(grade_a_or_aplus_pct, 2) AS grade_a_pct,
    ROUND(hsts_pct, 2) AS hsts_pct,
    ROUND(csp_pct, 2) AS csp_pct,
    ROUND(tls_valid_pct, 2) AS tls_valid_pct
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/web-tech-stack-and-security-posture-6m-2026-12.parquet')
WHERE record_type = 'stack_security_posture'
  AND graded_sites >= 10000
ORDER BY grade_a_or_aplus_pct DESC
LIMIT 15;
