-- ============================================================================
-- b2b_technographics_leads.sql
-- Sumlator DuckDB Cookbook — Live B2B Technographics & Outbound Prospecting
--
-- Queries live Sumlator REST APIs (/api/v1/explore, /api/v1/datasets) and
-- CC BY 4.0 Parquet snapshots directly over HTTPS via DuckDB httpfs —
-- zero downloads, zero API key required (optional X-API-Key raises limits).
--
-- Run: duckdb < queries/b2b_technographics_leads.sql
-- Explore live: https://sumlator.com/explorer | https://sumlator.com/datasets
-- ============================================================================

INSTALL httpfs;
LOAD httpfs;

-- B2B-1. Live Shopify Stores in Germany (DACH E-Commerce Leads via /api/v1/explore)
SELECT
    item.domain,
    item.global_rank,
    item.primary_country,
    item.security_grade,
    item.cdn_provider,
    item.email_provider,
    item.has_dmarc,
    item.has_llms_txt
FROM (
    SELECT unnest(items) AS item
    FROM read_json_auto('https://sumlator.com/api/v1/explore?q=tech%3Ashopify+country%3ADE&limit=25')
)
ORDER BY item.global_rank ASC NULLS LAST
LIMIT 15;

-- B2B-2. Live Stripe-Powered Accounts in Germany (Payments / SaaS Technographics)
SELECT
    item.domain,
    item.global_rank,
    item.primary_country,
    item.security_grade,
    item.hosting_provider,
    item.email_provider,
    item.has_spf,
    item.has_dmarc
FROM (
    SELECT unnest(items) AS item
    FROM read_json_auto('https://sumlator.com/api/v1/explore?q=tech%3Astripe+country%3ADE&limit=25')
)
ORDER BY item.global_rank ASC NULLS LAST
LIMIT 15;

-- B2B-3. Live Elementor Websites in France (Agency / CMS Migration Prospects)
SELECT
    item.domain,
    item.global_rank,
    item.primary_country,
    item.security_grade,
    item.cdn_provider,
    item.email_provider,
    item.has_dmarc
FROM (
    SELECT unnest(items) AS item
    FROM read_json_auto('https://sumlator.com/api/v1/explore?q=tech%3Aelementor+country%3AFR&limit=25')
)
ORDER BY item.global_rank ASC NULLS LAST
LIMIT 15;

-- B2B-4. High-Traffic EU/US Accounts Missing DMARC or Below Grade B (Security SaaS Outbound)
SELECT
    r.global_rank,
    r.domain,
    r.primary_country,
    t.security_grade,
    t.has_spf,
    t.has_dmarc,
    t.email_provider,
    t.cdn_provider
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/top-100k-rankings.parquet') r
JOIN read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/top-100k-tech-stack.parquet') t
  USING (domain)
WHERE r.primary_country IN ('DE', 'FR', 'GB', 'US')
  AND r.global_rank <= 50000
  AND (t.has_dmarc = false OR t.security_grade IN ('D', 'F'))
ORDER BY r.global_rank ASC
LIMIT 20;

-- B2B-5. Global Market Sizing Across 238 CrUX Countries (Live CSV Dataset API)
SELECT
    country_code,
    country_name,
    domain_count,
    latest_yyyymm
FROM read_csv_auto('https://sumlator.com/api/v1/datasets/countries-238-summary?format=csv')
ORDER BY domain_count DESC
LIMIT 15;
