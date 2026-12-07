---
name: gethookd
description: Official operating rules, credit-billing guardrails, media-link expiration rules, and cap-embroidery competitor research workflows for the GetHookd Meta ad-intelligence MCP server (`gethookd`). Read this skill before calling GetHookd tools for competitor research, creative research, ad inspiration, brand spying, swipe files, or cap embroidery idea mining.
---

# GetHookd MCP Operating & Cap-Idea Research Guide

GetHookd is a Meta (Facebook/Instagram) ad-intelligence platform (~5–6M active ads across 400k+ brands). The MCP server is configured as `gethookd` (`https://app.gethookd.ai/api/mcp/v1`).

## 1. Profile First (`get_user_profile`)

- Always call `get_user_profile` first (it is **free**) at the start of ad/brand/competitor research, or whenever the user asks what GetHookd knows about them (never answer from chat memory).
- Apply `search_ads_arguments` (`geo`, `niche`, `query`) returned by `get_user_profile` unless intentionally searching outside the stored niche (keep `geo` and `language`).
- If `survey_status` is `"pending"` and `script` is returned (`survey_deferred: false`), follow the returned `script` verbatim. Store only what the user explicitly typed in the conversation via `save_user_profile` (also **free**).

## 2. Credit & Billing Guardrails (Hard Rules)

GetHookd charges workspace credits per call, and paginated list tools (`search_ads`, `run_saved_search`, `list_brand_spies`, `list_boards`, `list_clone_ads`, `list_products`, `list_shops`, etc.) charge **per result returned**.

- **Ask before spending**: State the cost (check `cost.units` on the tool schema) and confirm with the user before writes, large paid runs, or starting a Brand Spy (`start_brand_spy` costs ~8x a normal call).
- **Keep `limit` / `per_page` small**: Use `limit: 10` on initial searches and `<= 20` unless the user explicitly asks for more. Keep `compact: true` (default) on `search_ads` unless full records are needed, and pass `ads_per_brand_limit: 1` when discovering distinct competitor brands.
- **Free reads (0 credits)**: `get_user_profile`, `save_user_profile`, `get_ad`, `get_ad_media`, `get_brand`, `search_brands`, `get_top_ads`, `list_swipe_file`, `list_saved_searches`, `list_creative_categories`, `list_niches`, `list_geo_countries`, `list_page_types`, `list_technologies`, `get_ad_technologies`, and `analyze_creatives`.
- **Ultra-cheap market sizing (`0.01 credits` flat)**:
  - Use `aggregate_ads(group_by="brand_id", query="...")` (flat 1 unit per call, 0 ad rows) to rank the biggest active advertisers for any keyword, then hydrate top `brand_id` values for **0 credits** via `get_brand(brand_id=...)`.
  - Use `get_creative_breakdown` (flat 1 unit per call) for a spied brand's or shop's full creative mix; always quote `coverage.percent`.
- **Size multi-page competitors by domain**: One store is often advertised by multiple Facebook Pages (e.g., `wisebookvibe.com`, `godmerch.com`). Use `get_domain_advertisers(domain)` to see the full operation.
- **Monitor credits**: Every response includes `used_credits` and `remaining_credits`. Warn the user if `remaining_credits` runs low.

## 3. Media & Logo URLs Expire in 24 Hours

- Every image, video, and logo URL returned by GetHookd is signed and **expires after 24 hours**.
- **Never put raw media URLs into persistent deliverables** (reports, Markdown docs, Git repos, decks). Always use the ad's permanent `share_url` (`https://app.gethookd.ai/share/ad/...`).
- Calling `get_ad(ad_id)`, `get_brand(brand_id)`, or `get_ad_media(ad_id)` is **free** — call `get_ad_media(ad_id)` to inspect creative pixels inline right before feeding an idea into the `/etsy-cap-embroidery` pipeline!

## 4. Cap-Embroidery Idea Mining Filter Rules (Pair with `/etsy-cap-embroidery`)

When mining Facebook Ads on GetHookd to adapt graphics onto caps (`~5.0cm` max crown height, `4:3`–`3:2` horizontal borderless silhouette):

1. **Prioritize**:
   - Scenic/gallery miniatures & Ukiyo-e / mythological creatures (*Derschutze*, *Shizuka Collective*) -> **Route 3 (5-Panel Cream Two-Tone)** or **Route 2 (Solid Navy / Forest Green)**.
   - Dark Fantasy, Gothic nature (moths, ravens, moons, botanicals), Medieval knights, Vintage workwear icons (*Saint Kaizen*, *Disturbia*, *Demons Behind Me*) -> **Route 1 (Vintage Washed Charcoal / Army Green / Navy)**.
   - Mediterranean / Cocktail / Resort / Golf micro-icons (*Saint Paradiso*, *Embroplace*, *Stitch Golf*) -> **Route 3 (5-Panel Cream + Burgundy / Forest Green / Navy)**.
   - Subtle everyday micro-icons & outdoor/heritage emblems (*wisebookvibe.com*, *Elivue*, *Consecutivte*).
2. **Exclude**:
   - Custom customer-upload POD (pet/family photo portraits, family-name sweaters) that require personalization per order.
   - Licensed/copyrighted Anime, Disney, Marvel, or sports-team IP.
   - Tall vertical full-back designs or dense multi-line text slogans that turn into blobs at `5.0cm` cap scale.
