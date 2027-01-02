# Sumlator DuckDB Cookbook (`sumlator-duckdb-cookbook`)

[![Code License: MIT](https://img.shields.io/badge/Code%20License-MIT-000000.svg)](LICENSE)
[![Data License: CC BY 4.0](https://img.shields.io/badge/Data%20License-CC%20BY%204.0-000000.svg)](https://creativecommons.org/licenses/by/4.0/)
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25889301.svg)](https://doi.org/10.5281/zenodo.25889301)
[![Datasets: 36 Live Parquet](https://img.shields.io/badge/Parquet%20Datasets-48%20Live-000000.svg)](https://github.com/sumlator/sumlator-open-datasets)
[![DuckDB httpfs](https://img.shields.io/badge/DuckDB-httpfs%20Verified-000000.svg)](scripts/run_all.py)
[![Hugging Face Hub](https://img.shields.io/badge/Hugging%20Face-36%20Repos%20%C2%B7%2048%20Datasets-000000.svg)](https://huggingface.co/sumlator)
[![Kaggle Datasets](https://img.shields.io/badge/Kaggle-36%20Datasets%20%C2%B7%2017%20Notebooks-000000.svg)](https://www.kaggle.com/datasets/sumlator)
[![PyPI sumlator](https://img.shields.io/badge/PyPI-pip%20install%20sumlator-000000.svg)](https://pypi.org/project/sumlator/)

Reproducible **DuckDB `httpfs`** SQL recipes and copy-paste 1-liners querying **48 live CC BY 4.0 Parquet datasets** (Permanent CERN Zenodo DOI [`10.5281/zenodo.25889301`](https://doi.org/10.5281/zenodo.25889301)) exported from **[Sumlator (sumlator.com)](https://sumlator.com)** — an Open Web Intelligence platform uniting **Multi-Source Website Rankings (`19.5M+` domains / `9` sources / `238` countries)**, **Raw Web Stack Search (`9.0M+` deep-crawled sites + `126.1M` backlinks)**, **Tech Stack & Infrastructure Intelligence (`50,000+` signatures)**, and **Security / OSINT / AI-Readiness** — directly over HTTPS with **zero downloads, zero API keys, zero login**.

- **Interactive Cookbook Portal (GitHub Pages):** https://sumlator.github.io/sumlator-duckdb-cookbook/
- **Interactive Web Explorer (Raw HTML/Header/Tech Search):** https://sumlator.com/explorer
- **Open Datasets Portal & Methodology:** https://sumlator.com/datasets
- **SHA-256 Empirical Research Reports:** https://sumlator.com/reports
- **API & Zero-Auth MCP Server Docs:** https://sumlator.com/developers
- **Upstream Parquet & CSV Repository:** https://github.com/sumlator/sumlator-open-datasets ([`2027-01/CATALOG.json`](https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2027-01/CATALOG.json) · [`2027-01/DATA_DICTIONARY.md`](https://github.com/sumlator/sumlator-open-datasets/blob/main/2027-01/DATA_DICTIONARY.md))
- **Hugging Face Hub (`hf://` Direct DuckDB Mirror):** https://huggingface.co/sumlator · https://huggingface.co/datasets/sumlator/sumlator-open-web-datasets
- **Kaggle Open Datasets Mirror (`8` Public Repos · `20` CC BY 4.0 Parquet Sets):** https://www.kaggle.com/datasets/sumlator/sumlator-open-web-datasets-2026-12

---

## Quickstart

Run any standalone recipe directly from your terminal (DuckDB v1.0+ / v2.0+):

```bash
duckdb < queries/01_security_cliff.sql
```

Or run the entire 8-file, 28-query verification suite via Python (`pip install duckdb`):

```bash
python scripts/run_all.py
```

Or query any of the **20 datasets** directly from the **[Hugging Face Hub mirror](https://huggingface.co/datasets/sumlator/sumlator-open-web-datasets)** using DuckDB's native `hf://` URI:

```sql
SELECT cohort_key, ROUND(zero_big4_sovereign_all4_pct, 1) AS zero_big4_pct, ROUND(cf_dns_and_host_spof_pct, 1) AS cf_spof_pct
FROM read_parquet('hf://datasets/sumlator/sumlator-open-web-datasets/data/infra-spof-concentration-6m-2026-12.parquet')
WHERE record_type = 'country_spof' ORDER BY zero_big4_sovereign_all4_pct DESC LIMIT 10;
```

---

## Interactive Python + DuckDB Notebooks (17 Live Public Kaggle & Google Colab Mirrors)

Prefer visual charts & pandas tables alongside DuckDB SQL? Launch any of our **17 pre-executed Jupyter notebooks** (`52` embedded matplotlib charts) directly on **Kaggle Notebooks** (live public, zero setup) or **Google Colab** (streams live Hugging Face ZSTD Parquet via DuckDB `httpfs`, zero downloads):

| Notebook | Coverage & Real Findings | Launch |
|---|---|---|
| **AI Economy & `/llms.txt` Adoption (`3.45M+` Sites)** | `Top 1K` blocks `GPTBot` at `30.75%` vs `10.21%` all-web (`3.0×` cliff); `D2C` leads `/llms.txt` (`72.33%`) | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/sumlator/sumlator-open-datasets/blob/main/notebooks/01_ai_economy_llms_txt_adoption_3m.ipynb) [![Kaggle](https://img.shields.io/badge/Kaggle-Notebook-20BEFF?logo=kaggle&logoColor=white)](https://www.kaggle.com/code/sumlator/ai-economy-llms-txt-adoption-3m) |
| **Email & DNS Centralization (`7.71M` Domains)** | `Cloudflare 23.20%` DNS, `M365 40.97%` Top-10K DNS, `Google Workspace 24.10%` Top-10K SPF, `Amazon SES 8.49×` skew | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/sumlator/sumlator-open-datasets/blob/main/notebooks/02_email_dns_infrastructure_centralization_7m.ipynb) [![Kaggle](https://img.shields.io/badge/Kaggle-Notebook-20BEFF?logo=kaggle&logoColor=white)](https://www.kaggle.com/code/sumlator/email-dns-infrastructure-centralization-7m) |
| **Web CVE & Hosting ASN Security (`500` ASNs)** | `73.59%` passive CVE OS-backport noise vs `26.41%` high-confidence; `Managed-Platform` (`40.75`) & `AS29222 Infomaniak` (`56.08`) lead | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/sumlator/sumlator-open-datasets/blob/main/notebooks/03_web_cve_hosting_asn_security_posture.ipynb) [![Kaggle](https://img.shields.io/badge/Kaggle-Notebook-20BEFF?logo=kaggle&logoColor=white)](https://www.kaggle.com/code/sumlator/web-cve-hosting-asn-security-posture) |
| **B2B SaaS via DNS TXT Records (`7.71M` Domains)** | `218` SaaS tools (`5.89M` proofs); `Anthropic 17.05%` Top-10K; `Docker 133.7×` & `Fastly 121.4×` enterprise skew | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/sumlator/sumlator-open-datasets/blob/main/notebooks/04_b2b_saas_dns_txt_verification_share_7m.ipynb) [![Kaggle](https://img.shields.io/badge/Kaggle-Notebook-20BEFF?logo=kaggle&logoColor=white)](https://www.kaggle.com/code/sumlator/b2b-saas-dns-txt-verification-share-7m) |
| **Global 201-Country Web Security & Migrations** | `SG 52.02`, `AU 51.25` (`53.0%` HTTP/3), `NZ 50.93`, `US 48.67`; 1-yr migrations led by `Cloudflare (+228)`, `Nginx (+183)`, `Astro (+80)` | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/sumlator/sumlator-open-datasets/blob/main/notebooks/05_global_country_web_security_index.ipynb) [![Kaggle](https://img.shields.io/badge/Kaggle-Notebook-20BEFF?logo=kaggle&logoColor=white)](https://www.kaggle.com/code/sumlator/global-country-web-security-index) |
| **Top-500 TLD Economy & 102-Industry AI Blocking** | `.ai 29.9%` Next.js & `47.7%` `/llms.txt`; `.gov 34.8%` Grade A/A+; `Daily News 23.4%` GPTBot block vs `5.0%` OAI-SearchBot | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/sumlator/sumlator-open-datasets/blob/main/notebooks/06_tld_economy_and_ai_blocking_by_category.ipynb) [![Kaggle](https://img.shields.io/badge/Kaggle-Notebook-20BEFF?logo=kaggle&logoColor=white)](https://www.kaggle.com/code/sumlator/tld-economy-ai-blocking-by-category) |
| **Global CDN/Edge & SSL CA Centralization** | Top 35 CDNs + Top 40 TLS CAs (`5.80M` HTTPS sites: `Let's Encrypt 62.55%` all-web vs `22.70%` Top-10K) + `pip install sumlator` SDK | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/sumlator/sumlator-open-datasets/blob/main/notebooks/07_cdn_edge_and_ssl_ca_centralization.ipynb) [![Kaggle](https://img.shields.io/badge/Kaggle-Notebook-20BEFF?logo=kaggle&logoColor=white)](https://www.kaggle.com/code/sumlator/cdn-edge-and-ssl-ca-centralization) |
| **JS Frameworks CrUX CWV & E-Commerce Stack** | `Next.js 15.86%` Top-1K (`4.88×` skew) + real CrUX Mobile CWV + 16 e-commerce platforms across 35 countries + `pip install sumlator` | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/sumlator/sumlator-open-datasets/blob/main/notebooks/08_js_frameworks_cwv_and_global_ecommerce_stack.ipynb) [![Kaggle](https://img.shields.io/badge/Kaggle-Notebook-20BEFF?logo=kaggle&logoColor=white)](https://www.kaggle.com/code/sumlator/js-frameworks-cwv-and-ecommerce-stack) |
| **Web Servers & Global Protocol Modernization** | `Cloudflare 39.28%` (`81.7%` HTTP/3), `Nginx 14.2%` Top-1K + 201-country IPv6/HTTP3/DNSSEC/CAA index + `pip install sumlator` | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/sumlator/sumlator-open-datasets/blob/main/notebooks/09_web_servers_and_global_protocol_modernization.ipynb) [![Kaggle](https://img.shields.io/badge/Kaggle-Notebook-20BEFF?logo=kaggle&logoColor=white)](https://www.kaggle.com/code/sumlator/web-servers-and-protocol-modernization) |
| **Web Analytics, Privacy & Payment Gateways** | 17 analytics/privacy tools (`GTM`, `GA4`, `Matomo`, `Plausible`, `PostHog`) + 16 Fintech checkout rails (`Stripe`, `Apple Pay`, `Shop Pay`, `Klarna`) | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/sumlator/sumlator-open-datasets/blob/main/notebooks/10_web_analytics_and_payment_gateways_global.ipynb) [![Kaggle](https://img.shields.io/badge/Kaggle-Notebook-20BEFF?logo=kaggle&logoColor=white)](https://www.kaggle.com/code/sumlator/web-analytics-and-payment-gateways-global) |
| **State of the Live Web 2027 — Master Report (4 Pillars)** | Synthesizes all `36` datasets (`19.5M+` 9-source rankings & TLD economy, CrUX CWV & `Stripe 66.67%` Top-1K, `NL 50.0` 201-country protocols, `Gaming +18.5pp` AI split) + `pip install sumlator` | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/sumlator/sumlator-open-datasets/blob/main/notebooks/11_state_of_the_live_web_2027_master_report.ipynb) [![Kaggle](https://img.shields.io/badge/Kaggle-Notebook-20BEFF?logo=kaggle&logoColor=white)](https://www.kaggle.com/code/sumlator/state-of-the-live-web-2027-master-report) |
| **CMS, Headless Platforms & Cloud/PaaS (`9.0M+` Sites)** | `WordPress 1.79M`, `Shopify 89.3% A/A+`, `Astro 80.4% Desktop CWV`, `Cloudflare 81% IPv6` vs `AWS 9.1%`, `Vercel`/`Netlify`/`Fly.io` + `pip install sumlator` | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/sumlator/sumlator-open-datasets/blob/main/notebooks/12_cms_headless_and_cloud_paas_share_9m.ipynb) [![Kaggle](https://img.shields.io/badge/Kaggle-Notebook-20BEFF?logo=kaggle&logoColor=white)](https://www.kaggle.com/code/sumlator/cms-headless-and-cloud-paas-share-9m) |
| **Email MX DMARC Enforcement & Schema.org (`9.0M+` Sites)** | `M365 70.9%` vs `Google Workspace 56.1%` dual SPF+DMARC, `Barracuda 86%`/`Mimecast 83.5%`, `2.57M` JSON-LD sites (`WebSite 82.3%`, `Corporation 7.98x`) + `pip install sumlator` | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/sumlator/sumlator-open-datasets/blob/main/notebooks/13_email_mx_dmarc_enforcement_and_schema_org_9m.ipynb) [![Kaggle](https://img.shields.io/badge/Kaggle-Notebook-20BEFF?logo=kaggle&logoColor=white)](https://www.kaggle.com/code/sumlator/email-mx-dmarc-enforcement-and-schema-org-9m) |
| **Marketing CRM, Live Chat & Programmatic AdTech (`9.0M+` Sites)** | `Mailchimp 68K`, `HubSpot 67K`, `Klaviyo 48K`, `Meta Pixel 303K`, `AdSense 171K`, `GAM 73K`, `Magnite`/`PubMatic`/`Prebid.js` + `pip install sumlator` | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/sumlator/sumlator-open-datasets/blob/main/notebooks/14_marketing_crm_chat_and_adtech_monetization_9m.ipynb) [![Kaggle](https://img.shields.io/badge/Kaggle-Notebook-20BEFF?logo=kaggle&logoColor=white)](https://www.kaggle.com/code/sumlator/marketing-crm-chat-and-adtech-monetization-9m) |
| **Web Fonts, CSS/UI Libs & Video Embeds CrUX CWV (`9.0M+` Sites)** | Real CrUX Mobile CWV (`Alpine 55.4%`, `jQuery 50.9%`, `Bootstrap 46.0%`, `Tailwind 35.8%`, `Lottie 33.3%`, `MUI 13.6%`) + `YouTube`/`Vimeo`/`Video.js`/`Mux` | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/sumlator/sumlator-open-datasets/blob/main/notebooks/15_web_fonts_css_ui_libs_and_video_cwv_impact_9m.ipynb) [![Kaggle](https://img.shields.io/badge/Kaggle-Notebook-20BEFF?logo=kaggle&logoColor=white)](https://www.kaggle.com/code/sumlator/web-fonts-css-ui-libs-and-video-cwv-impact-9m) |
| **Analytics, Tag Managers & Cookie Consent CMP Privacy CWV (`9.0M+` Sites)** | `GTM 1.82M (43.3% CWV)` vs `Matomo 61.4%`, GDPR 25 countries (`IT 30.3%`, `ES 20.0%`), `Cookiebot 54.7%` vs `OneTrust 30.6%` + `pip install sumlator` | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/sumlator/sumlator-open-datasets/blob/main/notebooks/16_analytics_tag_managers_and_cmp_privacy_cwv_9m.ipynb) [![Kaggle](https://img.shields.io/badge/Kaggle-Notebook-20BEFF?logo=kaggle&logoColor=white)](https://www.kaggle.com/code/sumlator/analytics-tag-managers-and-cmp-privacy-cwv-9m) |
| **TLS CAs, DNSSEC/CAA & E-Commerce CWV Security (`9.0M+` Sites)** | `5.87M` TLS CAs (`Let's Encrypt` vs `DigiCert`/`Amazon`/`HARICA` Top-10K + DNSSEC/CAA) + 16 E-Commerce platforms (`Shopify 89.4% A/A+` vs `WooCommerce 40.4% CWV`) | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/sumlator/sumlator-open-datasets/blob/main/notebooks/17_tls_ca_dnssec_and_ecommerce_cwv_security_9m.ipynb) [![Kaggle](https://img.shields.io/badge/Kaggle-Notebook-20BEFF?logo=kaggle&logoColor=white)](https://www.kaggle.com/code/sumlator/tls-ca-dnssec-and-ecommerce-cwv-security-9m) |

---

## Standalone Reproducible SQL Recipes (`queries/`)

Every `.sql` file below was executed live over HTTPS via DuckDB `httpfs` and verified non-empty (`0` failures):

| Recipe | Datasets Queried | Research Questions Answered |
|---|---|---|
| [`queries/01_security_cliff.sql`](queries/01_security_cliff.sql) | `#04`, `#10`, `#12` | Top-1K vs All-Web security header cliff (`HSTS`, `CSP`, `DMARC`, `CAA`), modern protocol enterprise skew, Top 12 countries by Security Maturity Index |
| [`queries/02_ranking_divergence.sql`](queries/02_ranking_divergence.sql) | `#18`, `#01` | Pairwise Jaccard & Spearman rho across 9 global ranking sources (`19.39M` apex domains), multi-source consensus distribution, TLD browser-vs-DNS bias |
| [`queries/03_asn_security_posture.sql`](queries/03_asn_security_posture.sql) | `#16`, `#14` | Weighted security posture across 6 hosting provider groups (`3.43M` reachable sites), Top 15 safest major ASNs, Cloud/ASN concentration (`CR1`/`CR3`/`HHI`) |
| [`queries/04_ai_crawler_policy.sql`](queries/04_ai_crawler_policy.sql) | `#09`, `#03` | `GPTBot` / `ClaudeBot` / `CCBot` training-vs-search `robots.txt` blocking across rank tiers & 25 industries, split-policy rates & `/llms.txt` adoption |
| [`queries/05_cve_exposure.sql`](queries/05_cve_exposure.sql) | `#05` | Aggregate web CVE passive telemetry with explicit `high`-confidence vs OS-backport `advisory` noise separation, Top CISA KEV CVEs by EPSS & exposure |
| [`queries/06_tech_stack_gravity_and_migrations.sql`](queries/06_tech_stack_gravity_and_migrations.sql) | `#17`, `#13`, `#08` | Highest-lift organic tech pairings (`4.26M` sites), longitudinal CMS/framework net migrations & retention, best Grade A/A+ stacks |
| [`queries/07_dns_tld_and_commercial_signals.sql`](queries/07_dns_tld_and_commercial_signals.sql) | `#06`, `#15`, `#11`, `#07`, `#01`+`#02` | Enterprise-skew DNS/Email/CA providers (`6.01M` domains), Top-100K elite-density TLDs, Payments/CMP adoption, Brand Ownership cluster precision, live Top-100K join |
| [`queries/08_infra_spof_and_gdpr_privacy.sql`](queries/08_infra_spof_and_gdpr_privacy.sql) | `#19`, `#20` (+ `hf://`) | 4-layer web infra SPOF & Big-4 dependency (`6.58M` DNS), DORA Zero-Big-4 sovereignty, GDPR Cookie CMP & privacy-first analytics (`4.37M`), programmatic SSP density via `hf://` |
| [`queries/b2b_technographics_leads.sql`](queries/b2b_technographics_leads.sql) | Live `/api/v1/explore` + `#01`/`#02` + `countries-238-summary` | Live B2B technographics prospecting (`tech:shopify country:DE`, `tech:stripe country:DE`, `tech:elementor country:FR`), EU/US Top-50K security-gap outbound leads, 238-market sizing |
| [`queries/wave9_ai_dns_saas_snapshots.sql`](queries/wave9_ai_dns_saas_snapshots.sql) | Live Wave 9 Dataset APIs (`4` CSV feeds) | Live `<1ms` RAM snapshots: `ai-economy-index` (`3.45M+` audited sites), `dns-tech-share`, `spf-senders-share`, and `txt-saas-share` (DNS TXT verified B2B SaaS adoption) |

---

## B2B Technographics & Automation Workflows (`workflows/`, `templates/`)

Turn live Sumlator technographics (`sumlator.com`) directly into CRM, spreadsheet, and workflow automation pipelines — **zero auth required to start** (optional free `X-API-Key` at https://sumlator.com/developers#api-keys):

- **n8n Workflow JSON (Ready to Import):** [`workflows/n8n-b2b-technographics-enrichment.json`](workflows/n8n-b2b-technographics-enrichment.json) — discovers target accounts via `GET /api/v1/explore` (e.g. `tech:shopify country:DE`), splits matched domains, enriches full profile/RDAP/security/backlinks via `GET /api/v1/domain/{domain}` with rate-limit-friendly batching & retry, and outputs clean CRM-ready rows.
- **Clay HTTP API Enrichment Guide:** [`templates/clay-sumlator-enrichment.md`](templates/clay-sumlator-enrichment.md) — exact Clay column JSON dot-paths for `/api/v1/domain/{{Domain}}`, `/api/v1/explore`, `POST /api/v1/bulk` (up to `2,000` domains/request), and live security/AI-readiness probes.
- **Google Sheets Formulas (`=SUMLATOR_EXPLORE`, `=SUMLATOR_BULK`):** https://github.com/sumlator/sumlator-sheets

---

## Visual Benchmarks (Monochrome SVGs from `sumlator-open-datasets`)

<table>
  <tr>
    <td><img alt="Multi-Source Web Ranking Divergence (9 Sources, 19.39M Apex Domains)" src="https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/charts/multisource-web-ranking-divergence-19m.svg" width="440" /></td>
    <td><img alt="Hosting Provider & ASN Security Posture Benchmark (Top 500 ASNs)" src="https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/charts/hosting-asn-security-posture-6m.svg" width="440" /></td>
  </tr>
  <tr>
    <td><img alt="AI Crawler robots.txt Blocking Across 2.31M Sites" src="https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/charts/ai-crawler-blocking-6m.svg" width="440" /></td>
    <td><img alt="Web CVE OS-Backporting Noise vs High-Confidence Telemetry" src="https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/charts/cve-backporting-noise-6m.svg" width="440" /></td>
  </tr>
  <tr>
    <td><img alt="Global 64-Country Web Security Maturity Index" src="https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/charts/country-web-security-index-2026.svg" width="440" /></td>
    <td><img alt="Web Tech Stack Co-Occurrence Gravity Matrix (4.26M Sites)" src="https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/charts/web-tech-cooccurrence-gravity-4m.svg" width="440" /></td>
  </tr>
  <tr>
    <td><img alt="Global 4-Layer Web Infrastructure SPOF & Vendor Concentration Index (6.58M Domains)" src="https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/charts/infra-spof-concentration-6m.svg" width="440" /></td>
    <td><img alt="Global GDPR CMP, Privacy Analytics & Ad-Tech Density Benchmark (4.37M Sites)" src="https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/charts/gdpr-cmp-analytics-adtech-density-4m.svg" width="440" /></td>
  </tr>
</table>

---

## 20 Live Copy-Paste DuckDB `httpfs` 1-Liners (All 20 Parquet Datasets)

Every query below runs in under 1 second with `duckdb -c "..."` (ensure `INSTALL httpfs; LOAD httpfs;` once).

### 1. Top 100K Global Rankings (8-Source RRF Consensus)
```sql
SELECT global_rank, domain, primary_country, crux_rank, tranco_rank, ROUND(pagerank, 2) AS pr
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/top-100k-rankings.parquet')
ORDER BY global_rank LIMIT 5;
```
> Top 3 live rows: `#1 google.com (US, PR 9.99)`, `#2 facebook.com (US, PR 9.95)`, `#3 youtube.com (US, PR 9.87)`.

### 2. Top 100K Web Tech Stack & Infrastructure
```sql
SELECT cdn_provider, COUNT(*) AS sites, ROUND(100.0*AVG(has_ipv6::INT),1) AS ipv6_pct, ROUND(100.0*AVG(has_dmarc::INT),1) AS dmarc_pct
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/top-100k-tech-stack.parquet')
WHERE cdn_provider IS NOT NULL AND cdn_provider <> '' GROUP BY 1 ORDER BY 2 DESC LIMIT 5;
```
> Top 3 live CDNs: `Cloudflare (2,882 sites, 64.7% IPv6, 79.5% DMARC)`, `Amazon CloudFront (1,002 sites, 19.2% IPv6, 88.2% DMARC)`, `Akamai (551 sites, 29.4% IPv6, 92.4% DMARC)`.

### 3. AI Bot Blocking & `/llms.txt` Segment Summary
```sql
SELECT segment, bot, total_checked, ROUND(disallow_pct, 2) AS block_pct, ROUND(llms_txt_pct, 2) AS llms_pct
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/ai-bot-blocking-and-llms-txt.parquet')
WHERE bot = 'GPTBot' ORDER BY disallow_pct DESC;
```
> Live output: `top_1k` blocks `GPTBot` at `23.92%` (`16.69%` `/llms.txt`), `top_100k` at `20.10%`, `top_10k` at `19.35%`.

### 4. Security Headers & Email Authentication Distribution
```sql
SELECT signal, MAX(CASE WHEN segment='top_1k' THEN ROUND(present_pct,1) END) AS top1k, MAX(CASE WHEN segment='all' THEN ROUND(present_pct,1) END) AS all_web
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/security-headers-and-email-auth.parquet')
WHERE signal IN ('hsts','csp','dmarc','dnssec','caa') GROUP BY 1 ORDER BY 2 DESC;
```
> Live output: `DMARC 85.9% vs 77.8%`, `HSTS 63.5% vs 55.8%`, `CSP 44.3% vs 35.3%`, `CAA 36.9% vs 21.1%`.

### 5. Web CVE Passive Exposure Aggregate Telemetry (OS-Backport Separated)
```sql
SELECT cve_id, tech_slug, affected_sites, ROUND(epss_score*100,1) AS epss_pct, is_kev
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/web-cve-exposure-aggregate-2026-12.parquet')
WHERE confidence_tier='high' AND is_kev ORDER BY affected_sites DESC LIMIT 5;
```
> Top high-confidence CISA KEV aggregate exposures (zero target lists): `CVE-2020-11023` (`jquery`, `292,811` sites, `85.5%` EPSS), `CVE-2026-119977` (`wordpress`, `73,431` sites), `CVE-2026-87902` (`wordpress`, `62,699` sites, `95.8%` EPSS).

### 6. DNS, Email Auth, TLS CA & Edge Infrastructure Ecosystems (`6.01M` Domains)
```sql
SELECT ecosystem, name, all_count, ROUND(all_pct,2) AS all_pct, ROUND(top_10k_pct,2) AS top10k_pct, ROUND(top_10k_vs_all_ratio,1) AS skew_x
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/dns-email-ca-ecosystems-6m-2026-12.parquet')
WHERE ecosystem='ca_issuer' ORDER BY all_count DESC LIMIT 5;
```
> Live CA leaders: `Let's Encrypt` (`2,489,790` sites, `61.30%` overall vs `24.01%` Top-10K), `Google Trust Services` (`1,045,131`, `25.73%`), `Sectigo` (`108,407`, `2.67%`, `2.2x` enterprise skew).

### 7. Website Industry Categories (`1.09M`) & Brand Ownership Clusters (`4.67M`)
```sql
SELECT name, distinct_domains, ROUND(share_pct,2) AS share_pct, ROUND(sec_grade_a_pct,1) AS grade_a_pct, top_market_country
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/category-and-ownership-clusters-summary-2026-12.parquet')
WHERE record_type='website_category' ORDER BY distinct_domains DESC LIMIT 5;
```
> Top categories: `E-Commerce` (`177,947` domains, `45.1%` Grade A), `D2C & Brand Stores` (`111,533`, `56.9%` Grade A), `Education` (`73,862`, `21.6%` Grade A).

### 8. Web Tech Stack Market Share & Security Posture (`6.6M` Sites)
```sql
SELECT tech_name, category, graded_sites, ROUND(grade_a_or_aplus_pct,1) AS grade_a_pct, ROUND(hsts_pct,1) AS hsts_pct
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/web-tech-stack-and-security-posture-6m-2026-12.parquet')
WHERE record_type='stack_security_posture' AND graded_sites>=10000 ORDER BY grade_a_or_aplus_pct DESC LIMIT 5;
```
> Highest-hardened major stacks: `Shopify` (`89.3%` Grade A/A+, `93.3%` HSTS), `Ruby on Rails` (`55.6%` Grade A/A+), `Next.js` (`38.5%` Grade A/A+, `65.8%` HSTS).

### 9. AI Crawler `robots.txt` Blocking & `/llms.txt` Policy (`2.31M` Sites)
```sql
SELECT segment_name, MAX(CASE WHEN bot_or_metric='GPTBot' THEN ROUND(disallow_pct,1) END) AS gptbot_blk, MAX(CASE WHEN bot_or_metric='OAI-SearchBot' THEN ROUND(disallow_pct,1) END) AS search_blk
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/ai-crawlers-and-llms-txt-6m-2026-12.parquet')
WHERE segment_type='website_category' GROUP BY 1 HAVING MAX(bots_checked)>=5000 ORDER BY 2 DESC LIMIT 5;
```
> Top training-vs-search split industries: `Gaming` (`24.9%` block `GPTBot` vs `1.9%` block `OAI-SearchBot`), `Daily & World News` (`20.7%` vs `3.6%`), `News & Media` (`16.1%` vs `3.4%`).

### 10. Modern Web Protocols & Frameworks by Rank Tier
```sql
SELECT name, MAX(CASE WHEN rank_tier='top_1k' THEN ROUND(adoption_pct,1) END) AS top1k, MAX(CASE WHEN rank_tier='all' THEN ROUND(adoption_pct,1) END) AS all_web, ROUND(MAX(top_1k_vs_all_ratio),2) AS ratio
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/modern-web-protocols-and-frameworks-6m-2026-12.parquet')
WHERE category='frontend_framework' GROUP BY 1 ORDER BY 2 DESC LIMIT 5;
```
> Live frontend elite skew: `Next.js` (`14.0%` Top-1K vs `4.2%` all-web = `3.35x`), `React` (`3.4%` vs `4.8%`), `Vue.js` (`2.3%` vs `1.4%` = `1.71x`).

### 11. Payments, Analytics, Cookie CMP & B2B Signals (`3.77M` Sites)
```sql
SELECT category, name, ROUND(adoption_pct,2) AS top10k_pct, ROUND(top_10k_vs_all_ratio,1) AS skew_x
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/payments-analytics-cmp-and-b2b-6m-2026-12.parquet')
WHERE rank_tier='top_10k' AND category='payments' ORDER BY adoption_pct DESC LIMIT 5;
```
> Live Top-10K payment signals: `Stripe` (`0.47%`, `1.1x` skew), `Apple Pay` (`0.31%`), `PayPal` (`0.13%`).

### 12. Global Country Web Security & Stack Index (`64` Countries)
```sql
SELECT country_code, country_name, ROUND(security_maturity_index,2) AS sec_idx, ROUND(dmarc_pct,1) AS dmarc_pct, ROUND(http3_pct,1) AS h3_pct
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/country-web-security-and-stack-index-2026-12.parquet')
ORDER BY security_maturity_index DESC LIMIT 5;
```
> Top 3 nations: `SG Singapore (56.66 index, 63.8% DMARC, 43.6% HTTP/3)`, `AU Australia (56.28, 78.5% DMARC, 52.1% HTTP/3)`, `NZ New Zealand (55.25, 72.4% DMARC)`.

### 13. E-Commerce, CMS Rank Tiers & Longitudinal Migrations
```sql
SELECT name, mig_before_sites, mig_after_sites, mig_net_change, ROUND(mig_retention_pct,1) AS ret_pct
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/ecommerce-cms-and-migrations-6m-2026-12.parquet')
WHERE record_type='longitudinal_migration' ORDER BY mig_net_change DESC LIMIT 5;
```
> Top net gainers: `Cloudflare (+228 net, 99.1% retention)`, `Nginx (+183 net, 97.8% retention)`, `Astro (+80 net, 99.2% retention)`.

### 14. Web Centralization, Cloud/ASN HHI & Cross-Border Sovereignty
```sql
SELECT rank_tier, total_sites, ROUND(cr1_pct,1) AS cr1, ROUND(cr3_pct,1) AS cr3, ROUND(hhi_index,0) AS hhi
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/web-centralization-cloud-asn-6m-2026-12.parquet')
WHERE record_type='asn_concentration' ORDER BY total_sites;
```
> Live ASN concentration: `top_1k` (`CR1 19.7%, CR3 43.8%, HHI 821`), `top_10k` (`CR1 23.7%, CR3 46.2%, HHI 957`), `top_100k` (`CR1 31.3%, CR3 50.0%, HHI 1,260`).

### 15. Global TLD Economy, Elite Density & Security (`19.39M` Domains)
```sql
SELECT tld, tld_class, ranked_domains, ROUND(elite_density_top_100k_pct,2) AS top100k_pct, ROUND(security_maturity_index,1) AS sec_idx
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/tld-economy-and-security-19m-2026-12.parquet')
WHERE ranked_domains>=25000 ORDER BY elite_density_top_100k_pct DESC LIMIT 5;
```
> Top elite-density TLDs: `.io` (`1.63%` in Top-100K, `40.8` sec index), `.ai` (`1.20%` in Top-100K, `52.8` sec index), `.tw` (`1.06%`).

### 16. Hosting Provider & ASN Security Posture (Top `500` ASNs, `3.43M` Sites)
```sql
SELECT asn, asn_name, provider_group, domains_crawled, ROUND(security_index_score,1) AS sec_idx
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/hosting-asn-security-posture-6m-2026-12.parquet')
WHERE domains_crawled>=10000 ORDER BY security_index_score DESC LIMIT 5;
```
> Top ASNs (`>=10K` sites): `AS29222 Infomaniak (56.1)`, `AS30148 Sucuri (55.9)`, `AS47583 Hostinger (51.0)`.

### 17. Web Tech Stack Co-Occurrence Gravity Matrix (Top `500` Pairs, `4.26M` Sites)
```sql
SELECT tech_a_name || ' + ' || tech_b_name AS pair, cooccurrence_sites, ROUND(lift,1) AS lift, ROUND(hsts_pct,1) AS hsts_pct
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/web-tech-cooccurrence-gravity-4m-2026-12.parquet')
WHERE signal_class='organic_stack_pairing' AND cooccurrence_sites>=10000 ORDER BY lift DESC LIMIT 5;
```
> Strongest organic gravity pairs: `Klaviyo + Shop Pay (41.0x lift, 99.7% HSTS)`, `Apple Pay + Klaviyo (35.4x lift)`, `Klaviyo + Shopify (33.9x lift)`.

### 18. Multi-Source Web Ranking Divergence (`9` Sources, `19.39M` Apex Domains)
```sql
SELECT source_a, source_b, intersection_count, ROUND(jaccard_pct,1) AS jaccard_pct, ROUND(spearman_rho,3) AS rho
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/multisource-web-ranking-divergence-19m-2026-12.parquet')
WHERE record_type='pairwise_divergence' AND tier='top_100k' ORDER BY jaccard_pct DESC LIMIT 5;
```
> Highest pairwise Top-100K agreement: `Majestic <-> Open PageRank` (`49.7%` Jaccard, `rho 0.688`), `Tranco <-> Host.io` (`39.6%` Jaccard, `rho 0.746`), `CF Radar <-> Tranco` (`36.2%` Jaccard, `rho 0.518`).

### 19. Global 4-Layer Web Infrastructure SPOF & Vendor Concentration (`6.58M` Domains)
```sql
SELECT cohort_key AS industry, total_dns_domains, ROUND(mean_4layer_hhi, 0) AS mean_hhi, ROUND(cf_dns_and_host_spof_pct, 1) AS cf_spof_pct, ROUND(big4_any_layer_all4_pct, 1) AS big4_pct
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/infra-spof-concentration-6m-2026-12.parquet')
WHERE record_type = 'industry_spof' ORDER BY cf_dns_and_host_spof_pct DESC LIMIT 5;
```
> Highest Cloudflare DNS+Host dual-layer SPOF industries: `gaming (76.4%, 94.8% Big-4)`, `sports (71.1%)`, `daily-news (61.9%)`, `saas-b2b (60.6%, all 4 layers > 2,500 HHI)`.

### 20. Global GDPR Cookie CMP, Privacy Analytics & Ad-Tech Density (`4.37M` Sites)
```sql
SELECT cohort_key AS country, jurisdiction_group, ROUND(any_cmp_pct, 2) AS cmp_pct, top_cmp_vendor, ROUND(privacy_first_analytics_pct, 2) AS priv_pct
FROM read_parquet('https://raw.githubusercontent.com/sumlator/sumlator-open-datasets/main/2026-12/gdpr-cmp-analytics-adtech-density-4m-2026-12.parquet')
WHERE record_type = 'country_privacy_index' ORDER BY any_cmp_pct DESC LIMIT 5;
```
> Top Cookie CMP adoption nations: `IT Italy (32.08%, Iubenda)`, `DK Denmark (22.09%, Cookiebot)`, `ES Spain (17.87%)`, `SE Sweden (16.97%)`, `DE Germany (16.90%, 10.16% privacy-first analytics)`.

---

## Sumlator Open-Source Ecosystem

| Repository | Description |
|---|---|
| [`sumlator/sumlator-open-datasets`](https://github.com/sumlator/sumlator-open-datasets) | Upstream CC BY 4.0 Parquet (ZSTD) & CSV releases + SHA-256 checksums + 16 SVG charts |
| [`sumlator/sumlator-mcp`](https://github.com/sumlator/sumlator-mcp) | Official zero-auth MCP Server `v2.0.0` (20 tools — Official MCP Registry Triple Distribution: Remote + npm + GHCR) |
| [`sumlator/sumlator-cli`](https://github.com/sumlator/sumlator-cli) | Zero-dependency v2.0.0 CLI (`npm`, [Homebrew](https://github.com/sumlator/homebrew-tap), [Scoop](https://github.com/sumlator/scoop-bucket), GHCR) for web stack search, backlinks, CVEs & audits |
| [`sumlator/sumlator-security-audit`](https://github.com/sumlator/sumlator-security-audit) | Zero-dependency GitHub Action for HTTP security header, SSL/TLS, SPF/DMARC & `/llms.txt` gates |
| [`sumlator/sumlator-sheets`](https://github.com/sumlator/sumlator-sheets) | Free Google Sheets Apps Script formulas (`=SUMLATOR_RANK`, `=SUMLATOR_TECH`, `=SUMLATOR_SECURITY`) |

## Citation & License

- **SQL & Scripts:** [MIT License](LICENSE)
- **Underlying Parquet Datasets:** [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) — Attribution: `Sumlator (https://sumlator.com)`
- Machine-readable citation metadata is provided in [`CITATION.cff`](CITATION.cff).
