# Clay HTTP API Enrichment Guide — Sumlator (Zero-Auth B2B Technographics)

Enrich any company table in [Clay](https://www.clay.com/) with live **Sumlator (`sumlator.com`)** global traffic rank, detected tech stack, DNS/Email/CDN providers, RDAP registrar & domain age, HTTP security grade, SPF/DMARC posture, and Common Crawl 126.1M backlink authority — **zero API key required to start** (optional free `X-API-Key` at https://sumlator.com/developers#api-keys raises daily limits).

---

## 1. Row-Level Domain Enrichment (Clay `HTTP API` Column)

Add a **HTTP API** enrichment column in Clay pointing at `/api/v1/domain/{domain}`:

- **Method:** `GET`
- **Endpoint:** `https://sumlator.com/api/v1/domain/{{Domain}}`
- **Headers:**
  - `Accept: application/json`
  - *(Optional)* `X-API-Key: <your-free-key>`
- **Rate Limit Safe Setting:** `60 req/min/IP` (set Clay column rate limit to **1 req/sec** for smooth zero-429 runs).

### Verify Live with `curl`
```bash
curl -s "https://sumlator.com/api/v1/domain/stripe.com" | jq '{
  domain,
  global_rank,
  primary_country,
  security_grade,
  cc_in_degree,
  passive_cve_count,
  dns: .tech.dns_provider,
  email: .tech.email_provider,
  registrar: .tech.registrar,
  registered_at: .tech.registered_at,
  has_dmarc: .tech.has_dmarc,
  tech_stack: .search_index.tech_stack
}'
```

### Exact Clay Output Column Mappings (Verified Live Schema)

| Clay Column Name | JSON Path | Example Value (`stripe.com`) |
|---|---|---|
| `Global Rank` | `global_rank` | `109` |
| `Primary Country` | `primary_country` | `US` |
| `Security Grade` | `security_grade` | `A` |
| `Detected Tech Stack` | `search_index.tech_stack` | `["React", "Cloudflare", ...]` |
| `DNS Provider` | `tech.dns_provider` | `AWS Route 53` |
| `Email Provider` | `tech.email_provider` | `Google Workspace` |
| `CDN Provider` | `tech.cdn_provider` | `Fastly` / `Cloudflare` |
| `Registrar` | `tech.registrar` | `SafeNames Ltd.` |
| `Registered At (RDAP)` | `tech.registered_at` | `1995-09-12T04:00:00.000Z` |
| `Has SPF` | `tech.has_spf` | `true` |
| `Has DMARC` | `tech.has_dmarc` | `true` |
| `Inbound Referring Domains` | `cc_in_degree` | `772776` |
| `Passive CVE Count` | `passive_cve_count` | `0` |

---

## 2. Pull Fresh B2B Technographics Lead Lists into Clay (`/api/v1/explore`)

Use Clay's **HTTP API** (or Webhook / n8n bridge via [`workflows/n8n-b2b-technographics-enrichment.json`](../workflows/n8n-b2b-technographics-enrichment.json)) to pull targeted company lists by live tech stack, country, security posture, or HTML/header signals:

- **Method:** `GET`
- **Endpoint:** `https://sumlator.com/api/v1/explore`
- **Query Params:** `q=<operator query>` & `limit=50`
- **Response Array Path:** `items` (each item already includes `domain`, `global_rank`, `primary_country`, `security_grade`, `cdn_provider`, `email_provider`, `registrar`, `has_dmarc`, `has_llms_txt`, `tech_stack`, `page_title`).

### Ready-to-Use B2B Prospecting Queries

| Use Case | `q` Parameter | Live `curl` Check |
|---|---|---|
| German Shopify Stores | `tech:shopify country:DE` | `curl -s "https://sumlator.com/api/v1/explore?q=tech%3Ashopify+country%3ADE&limit=10" \| jq '.items[:3][].domain'` |
| German Stripe SaaS Accounts | `tech:stripe country:DE` | `curl -s "https://sumlator.com/api/v1/explore?q=tech%3Astripe+country%3ADE&limit=10" \| jq '.items[:3][].domain'` |
| French Elementor Agencies / Sites | `tech:elementor country:FR` | `curl -s "https://sumlator.com/api/v1/explore?q=tech%3Aelementor+country%3AFR&limit=10" \| jq '.items[:3][].domain'` |
| High-Traffic Sites with `/pricing` & Grade D/F | `path:/pricing rank:<=100000 grade:F` | `curl -s "https://sumlator.com/api/v1/explore?q=path%3A%2Fpricing+rank%3A%3C%3D100000&limit=10" \| jq '.items[:3][].domain'` |
| AI-Ready Companies Publishing `/llms.txt` | `has:llms-txt country:US` | `curl -s "https://sumlator.com/api/v1/explore?q=has%3Allms-txt+country%3AUS&limit=10" \| jq '.items[:3][].domain'` |

Full 49-field query syntax: https://sumlator.com/explorer/syntax

---

## 3. High-Throughput Batch Enrichment (`POST /api/v1/bulk`)

Enrich up to **2,000 domains in a single HTTP request** (`20 req/min/IP`):

```bash
curl -s -X POST "https://sumlator.com/api/v1/bulk" \
  -H "Content-Type: application/json" \
  -d '{"domains":["stripe.com","shopify.com","cloudflare.com"]}' | jq '.results[] | {domain, global_rank, security_grade, email_provider, has_dmarc, tech_stack}'
```

---

## 4. Live Real-Time Security & AI-Readiness Probes (On-Demand)

For prospects not yet in the index or needing fresh live verification (`15 req/min/IP`):

- **Live HTTP Security Headers:** `GET https://sumlator.com/api/v1/live/headers?domain={{Domain}}`
- **Live DNS / SPF / DMARC / DNSSEC:** `GET https://sumlator.com/api/v1/live/dns-email?domain={{Domain}}`
- **Live AI Crawler & `/llms.txt` Check:** `GET https://sumlator.com/api/v1/live/ai-readiness?domain={{Domain}}`

### Handling Rate Limits (`HTTP 429`)
If you hit the public burst limit, Sumlator returns `Retry-After` and JSON `retry_after_seconds` plus a link to generate a free `X-API-Key` at https://sumlator.com/developers#api-keys (or pull bulk CC BY 4.0 snapshots directly from https://sumlator.com/datasets).

---

## Related Open-Source Tools
- **n8n Importable Workflow JSON:** [`workflows/n8n-b2b-technographics-enrichment.json`](../workflows/n8n-b2b-technographics-enrichment.json)
- **Google Sheets Formulas (`=SUMLATOR_BULK`, `=SUMLATOR_EXPLORE`):** https://github.com/sumlator/sumlator-sheets
- **Zero-Dep CLI (`npx -y sumlator-cli`):** https://github.com/sumlator/sumlator-cli
- **Official MCP Server (`https://sumlator.com/mcp`):** https://github.com/sumlator/sumlator-mcp
