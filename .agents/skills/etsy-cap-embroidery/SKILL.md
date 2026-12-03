---
name: etsy-cap-embroidery
description: >-
  Complete production pipeline and TobyFlow single-line universal prompts for transforming
  embroidery reference photos into original cap-proportioned 2D vectors, 3D machine embroidery
  cutouts, Top-1 color-matched Infinitee cap mockups, and Etsy-compliant macro detail shots.
  Use when the user asks for cap embroidery prompts, TobyFlow/Google Flow batch prompts,
  Infinitee cap blank matching, or Etsy embroidery cap listing optimization.
---

# Etsy Cap Embroidery & TobyFlow Master Pipeline (v2.3 — Eye-Tracking Optimized)

This skill runs a **4-step 100% Universal Image-to-Image Pipeline** optimized for **`Nano Banana Pro`** on **Google Flow / TobyFlow**, paired with **INFINI.Tee** physical cap blanks and **Etsy Creativity Standards** compliance.

## Pipeline Overview (Model: `Nano Banana Pro` | Aspect Ratio: `1:1`)

1. **Step 1 (`Ref Photo` ➔ `2D Vector`):** Extracts only the graphic theme/palette, creates a fresh IP-safe "same-vibe" sibling design in a horizontal `4:3`–`3:2` cap ratio on solid `#FFFFFF` white (zero context-breaking AI symbols, off-center face safety, airy woodcut negative space).
2. **Step 2 (`Step 1 Vector` ➔ `3D Embroidery Cutout`):** 1:1 structure lock converting flat color zones into >=1.5mm real machine embroidery rayon satin & tatami stitches on solid `#FFFFFF` white (no fabric backing, no checkerboard).
3. **Step 3 (`Step 2 Embroidery` ➔ `Etsy Hero Cap Mockup`):** Deterministically picks the **#1 highest-contrast Infinitee blank** (Contrast Veto + Echo-Accent Brim Rule), mounts at true ~5.0cm cap-hoop scale (1.4cm clearance above visor seam), framed at ~68% square fill on a brushed-steel studio stool.
4. **Step 4 (`Step 3 Hero Cap` ➔ `Etsy Slot #2 Macro Proof`):** 35-degree extreme macro close-up locking 100% cap twill & thread consistency (zero props, zero human models).

For the full 39-variant Infinitee blank inventory and URLs, read [infinitee-blanks.md](./references/infinitee-blanks.md).

---

## TobyFlow Single-Line Universal Prompts (Copy-Paste Ready)

> **Why Single-Line?** TobyFlow's batch queue treats newline characters (`\n`) as separate tasks. Each prompt below is flattened into **one unbroken line** so it can be pasted directly into TobyFlow `1:1` Reference Mode or Workflow Canvas Nodes without splitting.

### Node 1 — Reference Photo ➔ 2D Vector ("Same Vibe" Borderless & Anti-Blob Cap Redesign)
```text
Analyze ONLY the embroidered graphic in the attached reference photo (ignore the garment, cloth weave, background, and props) and create a NEW original 2D flat vector illustration with the exact same artistic style, historical/cultural mood, and winning color story ("same vibe" sibling design — subtly vary pose, props, or composition so it is original, NOT a 1:1 copy); STRICT CAP-ENGINEERING & EYE-TRACKING RULES: (1) MANDATORY BORDERLESS & OPEN NEGATIVE-SPACE UNBOXING — NEVER enclose the artwork in a rectangular box frame OR a solid oval/kidney sticker-like background wall blob! Strip away outer box borders and empty solid walls/skies so the main focal characters and foreground scenic elements (rocks, waves, branches, furniture, clouds) form a sculptural, breathable cutout silhouette where open sky/wall areas stay pure #FFFFFF background negative space; (2) ANTI-BLOB INTERNAL CONTRAST — NEVER render 100% single-shade dark-on-dark or black-on-black motifs that turn into an unreadable ink blot from afar; if the motif is gothic/dark/monochrome, weave crisp contrasting highlight threads (antique ivory, champagne gold, silver-grey, or crimson accents) into internal linework and symbols so every detail pops at 180px mobile thumbnail size; (3) ZERO TEXT & ZERO GIBBERISH — strictly NO letters, words, numbers, or pseudo-script anywhere on mats, books, scrolls, or cards (use pure geometric/ornamental linework instead) and NO out-of-context icons like musical notes; (4) Mandatory horizontal cap framing (4:3 to 3:2 wider-than-tall bounding box, NEVER a tall vertical portrait), keep small faces slightly off the dead-center vertical axis with bold clean features, and add subtle warm/light outer contours on dark edges plus crisp dark/slate contours on white edges; OUTPUT: clean borderless 2D flat vector art, solid color fills, zero gradients, zero fabric texture, centered on a pure flat solid #FFFFFF white background with zero shadows.
```

### Node 2 — 2D Vector ➔ 3D Machine Embroidery Cutout
```text
Convert the exact 2D graphic in the attached image 1:1 into an ultra-realistic macro studio cutout of commercial machine embroidery (calibrated to real 5.0cm cap embroidery stitch thickness, minimum 1.5mm thread column width — bolden hairline details into real stitchable threads and never invent text or pseudo-letters), isolated on a pure flat solid #FFFFFF white background; STRICT STRUCTURE LOCK: do NOT alter, add, redraw, or rearrange any shapes, symbols, negative-space openings, proportions, or colors from the attached 2D graphic; convert flat color zones into tactile 3D rayon embroidery threads using raised glossy 3D satin stitches for outlines, internal highlights, and fine details, and dense directional tatami fill stitches for larger areas, showing visible individual thread fibers and natural rayon sheen; NO background fabric, NO cloth backing, NO outer drop shadows, NO checkerboard — crisp die-cut stitched edges and clean white negative-space cutouts on solid #FFFFFF white, flat 90-degree front view.
```

### Node 3 — 3D Embroidery ➔ Top-1 Infinitee Hero Cap Mockup (Eye-Tracking & Mobile-CTR Optimized)
```text
High-converting Etsy bestseller product photography of a single curved-brim cap in a locked medium-close-up commercial framing (80mm product lens) where the cap fills 72%–75% of the square frame, resting at a clean three-quarter angle on the sleek top disc of a MATTE BEAD-BLASTED SATIN ALUMINUM studio pedestal (crop tightly right below the pedestal top rim so ZERO lower stool legs are visible, and keep the metal surface softly diffused with ZERO harsh white specular mirror glare so 100% of visual attention stays on the cap embroidery) against a warm neutral light-grey studio wall under soft diffused natural daylight; BALANCED MOOD-FIRST INFINITEE CAP MATCHER (pick the SINGLE #1 best match from this exact inventory while obeying CONTRAST VETO: never pick a crown color matching >=25% of outer perimeter threads): ROUTE 1 VINTAGE WASH 6-PANEL CAP (garment-washed distressed cotton twill dad cap with subtle faded vertical center seam and pre-curved visor) — choose FIRST whenever the graphic has a nocturnal, fire-lit, Dark Fantasy, Medieval, Gothic, poker/baroque, or gritty vintage mood whose lighter/metallic/warm threads pop dramatically on dark distressed twill: Faded Charcoal Washed Black, Vintage Washed Army Green, or Washed Navy; ROUTE 2 REGULAR SOLID DARK 6-PANEL CAP (structured smooth cotton twill curved-brim cap, monochrome crown & visor) — choose FIRST whenever the graphic features cozy night-blue, celestial, pale ivory, champagne gold, snow, or sakura pink tones needing a rich dark backdrop: Solid Dark Forest Green or Solid Classic Navy Blue; ROUTE 3 TWO-TONE 5-PANEL CREAM CAP (5-panel pinch-front construction with a wide UNDIVIDED smooth warm off-white cream front crown and contrasting pre-curved stitched visor + matching top button) — choose for daytime Ukiyo-e, ocean waves, multi-character illustrations, or sepia/earthy scenes with dark outlines that read sharpest on warm paper-cream, matching visor & button to the strongest accent thread (Classic Navy Blue, Dark Forest Green, Deep Burgundy, Espresso Brown, or Jet Black); REAL PRODUCTION HOOP SCALE: extract ONLY the exact embroidered graphic from the attached reference image (discarding all white background and white negative-space openings completely so the cap's cotton twill shows through open areas) and stitch it 1:1 onto the front crown occupying ~50% of the crown's vertical height (~5.0cm tall) with a clean 1.4cm blank fabric margin above the visor seam, realistic needle sink, micro-shadows, zero white halo, and crisp 3D glossy thread relief.
```

### Node 4 — Hero Cap ➔ Extreme Macro Stitch Proof (Etsy Slot #2)
```text
Extreme macro close-up commercial textile photography zooming tightly at an angled 35-degree perspective onto the front embroidered crown of the exact baseball cap shown in the attached reference image; STRICT CONSISTENCY LOCK: preserve 100% of the exact embroidered artwork, thread colors, cap crown fabric color, and cotton twill weave texture from the attached reference image without adding, removing, or altering any detail of the motif; fill ~75% of the frame with the embroidered front panel and a subtle hint of the curved visor edge below, with ZERO extra props or background objects; showcase hyper-realistic tactile machine embroidery craftsmanship with individual glossy 3D rayon satin and directional tatami threads, crisp needle perforations sinking into the diagonal cotton twill weave, natural thread sheen, shallow depth of field (85mm f/2.8 macro lens), and soft directional studio window light.
```

### Optional Utility — Clean Blank Cap Cutout (For Canva Color & Size Infographics)
```text
Clean commercial e-commerce catalog cutout of a completely BLANK unembroidered [5-panel two-tone cap with smooth undivided warm cream cotton twill crown and deep burgundy curved visor and top button], zero logos, zero text, zero props, three-quarter front angle, centered on a pure flat solid #FFFFFF white background with zero cast shadows, uniform studio lighting.
```

### Order Fulfillment — Wilcom Digitizer Master & Factory Tech Pack (Run Only When an Order Arrives)
- **Zero-Cost Method:** Simply attach `Auto Download` to **Node 1 (2D Vector)** and **Node 3 (Hero Cap)**. When an order comes in, send **Node 1** (for clean Wilcom vector tracing) + **Node 3** (for placement & stitch direction reference) to INFINI.Tee.
- **On-Demand Factory Tech Pack Prompt (1-Line — Input: Node 3 Hero Cap or Node 1 Vector):** Generates a single all-in-one embroidery factory specification sheet with flat orthographic vector art, dimension rulers (`5.0cm` height, `1.4cm` brim clearance), and thread color swatches.
```text
Create a clean, professional manufacturing Embroidery Factory Tech Pack specification sheet on a pure solid #FFFFFF white background based strictly on the attached cap reference image: on the LEFT 60% of the sheet, display the extracted front embroidery artwork as a flat, straight-on 90-degree orthographic 2D solid-color vector master (zero perspective distortion, zero fabric texture, crisp hard edges optimized for Wilcom DST digitizing, limited to 6–8 clean solid thread colors with >=1.5mm minimum line thickness) accompanied by clean technical dimension arrows indicating "Max Height: 5.0 cm" and proportional width; on the TOP RIGHT, show a small reference thumbnail of the finished cap indicating "Bottom Clearance from Visor Seam: 1.4 cm - Centered on Front Crown"; on the BOTTOM RIGHT, display a neat row of solid rectangular thread color swatches extracted accurately from the artwork labeled with stitch types ("Satin Outline / Detail" vs "Tatami Fill"); crisp technical layout, clean English labels, zero decorative clutter.
```

---

## Etsy Listing Slot & Compliance Checklist
- **Slot 1:** Node 3 output (Hero Cap on Steel Stool — *As Pictured / Recommended* default variant).
- **Slot 2:** Node 4 output (35° Macro Stitch Proof).
- **Slot 3:** Shared Canva **Color Options Infographic** (8–10 curated blanks + Thread Contrast Guarantee note).
- **Slot 4:** Shared Canva **Size & Hardware Guide** (`53–66cm / 20.8"–26"`, `7cm / 2.75" brim`, `12cm / 4.7" crown`, `100% Cotton Twill`, `Adjustable Metal Buckle` — anchor with real blank photos once sample caps arrive).
- **Etsy Disclosures:** Set item as *Made to Order*, declare your embroidery fulfillment shop as *Production Partner*, and avoid AI human models or multi-prop AI lifestyle flatlays.
