---
name: etsy-eye-tracking
description: >-
  Computational eye-tracking saliency, first-3-second gaze fixation heatmap, ROI attention share,
  internal graphic contrast at mobile search scale (180px), and Etsy thumbnail CRO audit for product
  images. Use whenever the user asks to evaluate product photos, mockups, thumbnails, eye tracking,
  visual attention, scroll-stopping power, or buyer UX on Etsy/e-commerce.
---

# Etsy Eye-Tracking & Visual Attention Audit Skill

Evaluates e-commerce/Etsy product thumbnails using a neuro-visual **Bottom-Up Pre-Attentive Saliency Model** (inspired by Itti-Koch V1 visual cortex modeling: Center-Surround Luminance Contrast + Red-Green & Blue-Yellow Opponent Color Channels + Local Spatial Edge Density + Foveal Center Prior) combined with an **Etsy Mobile 2-Column Grid Simulation (`180px` card width)**.

## Running the Eye-Tracking Heatmap & Metrics Script

Run [eye_track_audit.ps1](./scripts/eye_track_audit.ps1) via PowerShell:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File "C:\Users\TD STORE\.gemini\config\skills\etsy-eye-tracking\scripts\eye_track_audit.ps1" -InputDir "<folder_with_images>" -OutputDir "<artifact_or_output_folder>" -Filter "*High-converting*"
```

### Output Artifacts & Metrics Produced
1. **`eye_tracking_heatmap_grid.png`**: Side-by-side composite showing each original Hero image paired with its **Thermal Eye-Tracking Fixation Heatmap** (Blue ➔ Cyan ➔ Green ➔ Yellow ➔ Red peak fixation) and `#1 / #2` primary gaze hotspots.
2. **`etsy_mobile_180px_grid.png`**: Simulates how the thumbnails actually look side-by-side at real mobile phone search-grid resolution (`180px` wide) to catch "dark blob" or "washed-out micro-detail" failures.
3. **JSON/Console Quantitative Scores per Image**:
   - **`DesignAttentionPct`** *(Target: >= 38%)*: Share of total high-saliency fixation landing inside the central product motif/embroidery zone (`x: 0.28..0.68, y: 0.30..0.58`).
   - **`PropGlareDistractionPct`** *(Target: <= 20%)*: Attention hijacked by lower prop/stool specular highlights (`y: 0.65..0.95`). If > 22%, the prop/stool has excessive specular highlight glare stealing initial eye fixation away from the product!
   - **`DesignInternalContrast`** *(Target: >= 32 StdDev)*: Internal luminance standard deviation inside the motif zone at mobile thumbnail scale. Below `22` indicates a monochrome "ink-blot / blob" where internal linework vanishes on mobile screens.
   - **`CornerWatermarkCheck`**: Flags high-frequency corner anomalies (`x > 0.88, y > 0.88`) such as AI sparkle watermarks (`✦`).

## Interpretation Guidelines for Prompt Optimization
- **High Prop/Stool Glare (`PropGlareDistractionPct > 22%`):** Replace glossy/reflective metallic props with **matte bead-blasted / brushed low-glare surfaces** or soften specular rim reflections in the mockup prompt so the embroidery owns 100% of peak luminance contrast.
- **Low Internal Motif Contrast (`DesignInternalContrast < 22`):** Monochrome dark-on-dark embroidery (e.g. black satin on black tatami) collapses into an unreadable silhouette on mobile search. Enforce **two-tone metallic/ivory/accent highlight threads** inside monochrome motifs.
- **Dense Background Patch Blob:** When background walls/skies are stitched solid inside a rounded blob, focal character contrast drops and physical stitch count balloons (>30k stitches). Use **open negative-space backgrounds** so the cap crown fabric frames the focal subject directly.
