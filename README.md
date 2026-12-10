# ERP Manage Ecom — AI Automation, Skills & Production SOPs

Centralized repository for E-Commerce ERP workflows, Antigravity AI Skills, GetHookd Meta Ad-Intelligence workflows, TobyFlow/Google Flow batch pipelines, supplier catalogs, and conversion/eye-tracking tools.

---

## 📂 Repository Structure

```text
ERP-Manage-Ecom/
├── .agents/
│   └── skills/
│       ├── etsy-cap-embroidery/          # v2.8 Cap Embroidery & Wilcom e4.2 Master Skill (12.0×5.8cm Max)
│       │   ├── SKILL.md
│       │   └── references/
│       │       └── infinitee-blanks.md   # 39 INFINI.Tee Cap Blank Variants & CDN Links
│       ├── etsy-eye-tracking/            # Computational Visual Saliency & 180px Mobile Audit Skill
│       │   ├── SKILL.md
│       │   └── scripts/
│       │       └── eye_track_audit.ps1
│       └── gethookd/                     # GetHookd MCP Ad-Intelligence & Cap-Idea Mining Skill
│           └── SKILL.md
├── workflows/
│   ├── etsy-cap-embroidery/
│   │   ├── SESSION_SUMMARY.md
│   │   ├── tobyflow_quick_copy_v2.3.md   # 1-Line Permanent Prompts (v2.8 Factory 12.0×5.8cm + 40wt)
│   │   ├── infinitee_cap_catalog.md      # Full Blank Specs & Matching Guide
│   │   ├── eye_tracking_audit_report.md  # Saliency & Mobile Thumbnail CRO Report
│   │   └── assets/
│   │       ├── eye_tracking_heatmap_grid.png
│   │       └── etsy_mobile_180px_grid.png
│   └── gethookd-cap-research/
│       ├── SETUP_ON_NEW_MACHINE.md       # Quick safe MCP setup guide on any new machine
│       ├── mcp_config.example.json       # Redacted MCP config template (API key excluded)
│       └── cap_embroidery_brand_research.md # Curated FB Ad Brands & Winning Cap-Adaptable Ideas
├── .gitignore                            # Protects local mcp_config.json & API keys from Git
└── README.md
```

---

## 🚀 Quick Usage in Antigravity

When opening this repository as a Project/Workspace in **Google Antigravity**, all skills inside `.agents/skills/` are **automatically discovered and activated**:

- `/etsy-cap-embroidery` — Load the v2.8 Permanent 4-Node TobyFlow Cap Embroidery Pipeline calibrated to confirmed factory specs (**`Max Height 5.8cm × Max Width 12.0cm`**, Wilcom `e4.2` smooth bezier auto de-pixelate, horizontal `1–3` multi-sprite consolidation, true `40wt` thread gauge, zero-bleed 4-side cotton-twill margins, `6–8` sculpted tonal thread-plates `>=1.3–1.5mm`, `12K–16.5K` stitches, zero cartoonification + Rescue Stitch-Clean Refiner), Infinitee 39-blank inventory, and Wilcom Factory Tech Pack generator.
- `/etsy-eye-tracking` — Run neuro-visual Itti-Koch First-3s Gaze Fixation Heatmaps & 180px Etsy Mobile Search Grid audits on any output folder.
- `/gethookd` — Connect to GetHookd Meta Ad-Intelligence MCP with credit-safe guardrails and mine cap-adaptable embroidery motifs (see [`SETUP_ON_NEW_MACHINE.md`](./workflows/gethookd-cap-research/SETUP_ON_NEW_MACHINE.md)).

---

## 📌 Etsy Listing 4-Slot Safe SOP (Creativity Standards Compliant)

1. **Slot 1 (Hero Thumbnail):** Node 3 output (`72%–75%` frame fill on matte satin pedestal, Top-1 color-matched Infinitee blank, `No Watermark` ON).
2. **Slot 2 (Macro Stitch Proof):** Node 4 output (`35°` angled macro rayon satin & tatami weave proof).
3. **Slot 3 (Shared Canva Infographic #1):** Curated 8–10 Blank Color Options Chart + *Thread Contrast Guarantee* note.
4. **Slot 4 (Shared Canva Infographic #2):** Cap Dimensions (`53–66 cm / 20.8"–26"`, `7 cm brim`, `12 cm crown`) & Adjustable Metal Buckle Hardware spec.
