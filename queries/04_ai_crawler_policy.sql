-- ============================================================================
-- 04_ai_crawler_policy.sql
-- Sumlator DuckDB Cookbook — AI Crawler robots.txt Blocking & /llms.txt Policy
--
-- Datasets (CC BY 4.0, queried live over HTTPS via DuckDB httpfs):
--   1. ai-crawlers-and-llms-txt-6m-2026-12.parquet (2.31M sites)
--   2. ai-bot-blocking-and-llms-txt.parquet (segment summary)
--
-- Run: duckdb < queries/04_ai_crawler_policy.sql
-- Explore live: https://sumlator.com/reports | https://sumlator.com/datasets
-- ============================================================================

INSTALL httpfs;
LOAD httpfs;

-- 4A. AI Bot Blocking Rates Across Rank Tiers (Training vs Search Split)
SELECT
    bot_or_metric,
    bot_role,
    MAX(CASE WHEN segment_slug = 'top_1k'   THEN ROUND(disallow_pct, 2) END) AS top_1k_block_pct,
    MAX(CASE WHEN segment_slug = 'top_10k'  THEN ROUND(disallow_pct, 2) END) AS top_10k_block_pct,
    MAX(CASE WHEN segment_slug = 'top_100k' THEN ROUND(disallow_pct, 2) END) AS top_100k_block_pct,
    MAX(CASE WHEN segment_slug = 'all'      THEN ROUND(disallow_pct, 2) END) AS all_web_block_pct
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/ai-crawlers-and-llms-txt-6m-2026-12.parquet')
WHERE segment_type = 'rank_tier'
GROUP BY bot_or_metric, bot_role
ORDER BY top_1k_block_pct DESC NULLS LAST;

-- 4B. Top 15 Website Industries Blocking GPTBot vs Allowing OAI-SearchBot
SELECT
    segment_name AS industry,
    MAX(bots_checked) AS sites_checked,
    MAX(CASE WHEN bot_or_metric = 'GPTBot'                       THEN ROUND(disallow_pct, 2) END) AS gptbot_block_pct,
    MAX(CASE WHEN bot_or_metric = 'OAI-SearchBot'                THEN ROUND(disallow_pct, 2) END) AS oai_search_block_pct,
    MAX(CASE WHEN bot_or_metric = 'ClaudeBot'                    THEN ROUND(disallow_pct, 2) END) AS claudebot_block_pct,
    MAX(CASE WHEN bot_or_metric = 'block_gptbot_allow_oai_search' THEN ROUND(disallow_pct, 2) END) AS split_policy_pct,
    ROUND(MAX(llms_txt_pct), 3) AS llms_txt_pct
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/ai-crawlers-and-llms-txt-6m-2026-12.parquet')
WHERE segment_type = 'website_category'
GROUP BY segment_name
HAVING MAX(bots_checked) >= 1000
ORDER BY gptbot_block_pct DESC NULLS LAST
LIMIT 15;

-- 4C. /llms.txt Adoption vs AI Bot Blocking by Rank Segment
SELECT
    segment,
    bot,
    total_checked,
    ROUND(disallow_pct, 2) AS disallow_pct,
    ROUND(allow_pct, 2) AS allow_pct,
    ROUND(llms_txt_pct, 3) AS llms_txt_pct
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/ai-bot-blocking-and-llms-txt.parquet')
WHERE bot IN ('GPTBot', 'ClaudeBot', 'PerplexityBot')
ORDER BY segment, disallow_pct DESC;
