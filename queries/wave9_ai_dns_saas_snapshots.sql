-- ============================================================================
-- wave9_ai_dns_saas_snapshots.sql
-- Sumlator DuckDB Cookbook — Live AI Economy, DNS Tech, SPF Senders & TXT SaaS
--
-- Queries all 4 live <1ms RAM snapshot CSV endpoints published at
-- https://sumlator.com/api/v1/datasets/{name}?format=csv (CC BY 4.0, 0 auth).
--
-- Run: duckdb < queries/wave9_ai_dns_saas_snapshots.sql
-- Explore live: https://sumlator.com/datasets | https://sumlator.com/reports
-- ============================================================================

INSTALL httpfs;
LOAD httpfs;

-- W9-1. AI Economy Index (3.45M+ Audited Domains): /llms.txt & AI Bot Blocking by Rank Tier
SELECT
    segment_type,
    segment_label,
    sample_size,
    ROUND(llms_txt_pct, 2) AS llms_txt_pct,
    ROUND(gptbot_disallow_pct, 1) AS gptbot_block_pct,
    ROUND(claudebot_disallow_pct, 1) AS claudebot_block_pct,
    ROUND(oai_search_disallow_pct, 1) AS oai_search_block_pct,
    ROUND(perplexity_disallow_pct, 1) AS perplexity_block_pct
FROM read_csv_auto('https://sumlator.com/api/v1/datasets/ai-economy-index?format=csv')
WHERE segment_type = 'tier'
ORDER BY sample_size DESC
LIMIT 10;

-- W9-2. DNS Tech Share: Top DNS & Infrastructure Providers with Top-10K Enterprise Density
SELECT
    name,
    category,
    count AS domains,
    ROUND(share_pct, 2) AS share_pct,
    top10k_count,
    top100k_count
FROM read_csv_auto('https://sumlator.com/api/v1/datasets/dns-tech-share?format=csv&limit=100')
ORDER BY count DESC
LIMIT 15;

-- W9-3. SPF Senders Share: Corporate & Transactional Email Providers Detected via DNS SPF
SELECT
    name,
    count AS domains,
    ROUND(share_pct, 2) AS share_pct,
    top10k_count,
    top100k_count
FROM read_csv_auto('https://sumlator.com/api/v1/datasets/spf-senders-share?format=csv&limit=100')
ORDER BY count DESC
LIMIT 15;

-- W9-4. DNS TXT SaaS Verification Share: Verified B2B SaaS Footprint Across the Web
SELECT
    name,
    count AS verified_domains,
    ROUND(share_pct, 2) AS share_pct,
    top10k_count,
    top100k_count
FROM read_csv_auto('https://sumlator.com/api/v1/datasets/txt-saas-share?format=csv&limit=100')
ORDER BY count DESC
LIMIT 15;
