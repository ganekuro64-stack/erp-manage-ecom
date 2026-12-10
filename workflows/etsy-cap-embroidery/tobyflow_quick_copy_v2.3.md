# ⚡ TobyFlow Quick-Copy Sheet (Bản Chốt v2.5 — Giữ Nguyên Độ Tinh Xảo & Mở Rộng Full Trán Nón `12.5 × 5.6 cm` Chống Hoạt Hình Hóa)

> [!IMPORTANT]
> **4 Nguyên Tắc Kỹ Thuật Cốt Lõi Của v2.5 (Giữ Đẹp Boutique + Xưởng Thêu Tốt Không Cần Thu Nhỏ Xấu):**
> 1. **Mở rộng tối đa khung thêu nón `270° Wide Cap Frame` (`12.0–12.8 cm` ngang × `5.5–5.8 cm` cao):** Không bóp hình thành huy hiệu bé giữa trán (`~5×5cm`) như v2.4 nữa — trải rộng `70%–80%` bề ngang trán nón (`~70 cm²`, to gấp gần `3×`) để mọi chi tiết đạt `>= 1.2 mm` thực tế, vừa ngang cỡ hình ngực Embroplace vừa không bị xưởng chê nhỏ khó thêu.
> 2. **Cấm tuyệt đối Hoạt Hình Hóa (`ZERO CARTOONIFICATION`):** Cấm biến hoa/thú/anime thành sticker viền đen dày kiểu MS Paint, cấm chặt cụt thân thú thành đầu trọc (`M03`), cấm làm tan chảy mặt & kiến trúc (`M02`/`M05`).
> 3. **Kỹ thuật `Thread-Painting Tonal Layering` (`7–10` màu chỉ đặc · `14,000–22,000` mũi):** Chia khối sáng/trung/tối sắc nét dạng cel-shaded nối mép sạch (`>= 1.2 mm`), chỉ dọn bỏ bụi hạt ảnh chụp & nét xước `<0.5 mm`, giữ nguyên 95% thần thái cao cấp.
> 4. **Nhắc nhở TobyFlow 1 giây:** Nhớ **gạt BẬT công tắc `No Watermark`** ở thanh dưới cùng góc phải TobyFlow để ảnh xuất ra sạch 100% không dính ngôi sao `✦` của Gemini nhé!

> [!TIP]
> **Tại sao mỗi khối bên dưới được gộp thành 1 DÒNG DUY NHẤT (không có phím Enter xuống dòng)?**
> Trong **TobyFlow**, khi bạn dán vào **Batch Queue (Gen Tab)**, mỗi dấu xuống dòng (`Enter`) sẽ bị TobyFlow hiểu nhầm thành một lệnh tạo ảnh mới và cắt vụn prompt của bạn ra! Mình đã nén từng bước thành **1 dòng liền mạch duy nhất** — bạn chỉ cần bấm nút **Copy** góc phải từng ô là dán thẳng vào **TobyFlow (`1:1` Reference Mode hoặc Workflow Canvas Node)** chạy hàng loạt mượt 100%!

---

## ⚙️ Cài đặt chung trên Google Flow / TobyFlow
- **Model:** `🍌 Nano Banana Pro`
- **Aspect Ratio (Tỷ lệ):** `1:1 (Square)`
- **Reference Mode (khi chạy hàng loạt ở từng chặng):** `1:1` *(1 ảnh đầu vào khớp đúng 1 lần chạy prompt)*

```mermaid
flowchart LR
    A["Ảnh Mẫu Gốc"] --> B["NODE 1: Vector 2D Boutique Full-Crown (12.5×5.6cm · 7–10 Màu)"]
    B --> C["NODE 2: Chỉ Thêu 3D Thread-Painting & Satin 40wt"]
    C --> D["NODE 3: Ảnh Bìa Etsy Full Trán Nón (70–80% Width)"]
    D --> E["NODE 4: Zoom Macro Cận Chỉ 35° (Slot 2)"]
```

---

## 1️⃣ NODE 1 — Ảnh Ref Gốc ➔ Vector 2D Boutique Full Trán Nón `12.5×5.6cm` (v2.5 — Cấm Hoạt Hình · Giữ Full Thân & Độ Tinh Xảo)
- **Đầu vào:** Tập ảnh mẫu thêu gốc bất kỳ

```text
Analyze ONLY the embroidered graphic in the attached reference photo (ignore the garment, cloth weave, background, and props) and redesign it into a NEW original, boutique-grade 2D vector illustration for full-front cap embroidery with the exact same artistic genre, luxury streetwear/fine-art sophistication, dramatic mood, and winning color story ("same vibe" sibling design — subtly vary pose, angle, or arrangement so it is original, NOT a 1:1 copy); STRICT FULL-CROWN SCALE, ANTI-CARTOON & WILCOM STITCHABILITY RULES: (1) FULL WIDE-CROWN PROPORTION (KEEP LARGE 12.0–12.8CM × 5.5–5.8CM PHYSICAL SCALE) — NEVER shrink or chop wide scenes, full-body creatures, or sweeping botanical sprays into a tiny square center badge; preserve the full horizontal narrative/body span in a generous 1.8:1 to 2.3:1 panoramic cap-crown layout (or a balanced 4:3–3:2 layout ONLY when the reference is already a single compact character/icon); (2) ZERO CARTOONIFICATION & FULL ARTISTIC REFINEMENT — STRICTLY FORBID childish mascot clipart styling, FORBID thick uniform black cartoon marker outlines, FORBID chopping full-body beasts/figures into floating heads, and FORBID melting faces, hands, petals, fur, or architecture into featureless gummy blobs; preserve sharp anatomy, expressive cel-shaded facial/body planes, graceful botanical stems/petals, and crisp architectural structure; (3) THREAD-PAINTING TONAL LAYERING (7–10 RICH SOLID THREAD COLORS, 14,000–22,000 STITCHES) — express rich 3D depth, fur, drapery, and lighting using 7–10 harmonious solid spot-color thread tones arranged as razor-sharp interlocking tonal color zones (2–3 clean shadow/midtone/highlight planes meeting edge-to-edge without heavy cartoon outlines, each zone >=1.2mm stitchable width at 12.5cm cap width), replacing ONLY un-stitchable photographic blur, dusty stipple grain, chaotic <0.5mm pen scratches, and tiny floating confetti specks; (4) MANDATORY BORDERLESS & OPEN NEGATIVE-SPACE UNBOXING — strip away outer rectangular/octagonal box frames and empty solid sky/wall background fills so open areas remain pure #FFFFFF negative space; (5) ANTI-BLOB HIGHLIGHT CONTRAST & ZERO TEXT — on dark/gothic motifs, weave crisp tonal highlight planes (antique ivory, champagne gold, silver-grey, or crimson) so forms read clearly at 180px mobile size; strictly NO letters, words, numbers, or pseudo-script anywhere, and keep key faces slightly off the dead-center vertical axis; OUTPUT: refined borderless 2D vector art with crisp solid spot-color tonal planes, zero gradients, zero fabric texture, centered on a pure flat solid #FFFFFF white background with zero shadows.
```

---

## 2️⃣ NODE 2 — Ảnh 2D Vector ➔ Chỉ Thêu 3D Thread-Painting & Satin 40wt (v2.5 — Full `12.5×5.6cm` · Không Viền Đen Hoạt Hình)
- **Đầu vào:** Ảnh xuất ra từ **Node 1**

```text
Convert the exact 2D graphic in the attached image 1:1 into an ultra-realistic macro studio cutout of boutique commercial cap machine embroidery calibrated to a full-width 5.6cm × 12.5cm wide cap hoop (14,000–22,000 stitches, realistic 40wt rayon thread physics with clean >=1.2mm–1.5mm stitchable precision — preserve every sharp anatomical, botanical, and architectural detail without blobby rounding, zero tangled jump-stitch clutter, and never invent text or pseudo-letters), isolated on a pure flat solid #FFFFFF white background; STRICT 1:1 STRUCTURE & PALETTE LOCK: do NOT alter, crop, simplify, or rearrange any shapes, proportions, negative-space openings, or the 7–10 rich thread colors from the attached 2D graphic; translate layered tonal color zones into luxury multi-directional contour-following tatami thread-painting fills (creating natural 3D sheen and sculptural depth across muscles, fur, drapery, architecture, and petals) paired with crisp raised glossy 3D 40wt satin stitches for fine highlights, stems, borders, and sharp focal edges — NO thick black cartoon patch border, NO background fabric, NO cloth backing, NO outer drop shadows, NO checkerboard; crisp die-cut stitched edges and clean #FFFFFF white negative-space openings, flat 90-degree front view.
```

---

## 3️⃣ NODE 3 — Ảnh Chỉ Thêu ➔ Ảnh Bìa Nón Infinitee Top-1 Full Trán Nón (v2.5 — Rộng `70%–80%` Trán · `5.5–5.8cm × 11.5–12.8cm`)
- **Đầu vào:** Ảnh xuất ra từ **Node 2**

```text
High-converting Etsy bestseller product photography of a single curved-brim cap in a locked medium-close-up commercial framing (80mm product lens) where the cap fills 72%–75% of the square frame, resting at a clean three-quarter angle on the sleek top disc of a MATTE BEAD-BLASTED SATIN ALUMINUM studio pedestal (crop tightly right below the pedestal top rim so ZERO lower stool legs are visible, and keep the metal surface softly diffused with ZERO harsh white specular mirror glare so 100% of visual attention stays on the cap embroidery) against a warm neutral light-grey studio wall under soft diffused natural daylight; BALANCED MOOD-FIRST INFINITEE CAP MATCHER (pick the SINGLE #1 best match from this exact inventory while obeying CONTRAST VETO: never pick a crown color matching >=25% of outer perimeter threads): ROUTE 1 VINTAGE WASH 6-PANEL CAP (garment-washed distressed cotton twill dad cap with subtle faded vertical center seam and pre-curved visor) — choose FIRST whenever the graphic has a nocturnal, fire-lit, Dark Fantasy, Medieval, Gothic, poker/baroque, or gritty vintage mood whose lighter/metallic/warm threads pop dramatically on dark distressed twill: Faded Charcoal Washed Black, Vintage Washed Army Green, or Washed Navy; ROUTE 2 REGULAR SOLID DARK 6-PANEL CAP (structured smooth cotton twill curved-brim cap, monochrome crown & visor) — choose FIRST whenever the graphic features cozy night-blue, celestial, pale ivory, champagne gold, snow, or sakura pink tones needing a rich dark backdrop: Solid Dark Forest Green or Solid Classic Navy Blue; ROUTE 3 TWO-TONE 5-PANEL CREAM CAP (5-panel pinch-front construction with a wide UNDIVIDED smooth warm off-white cream front crown and contrasting pre-curved stitched visor + matching top button) — choose for daytime Ukiyo-e, ocean waves, multi-character illustrations, botanical meadows, or sepia/earthy scenes that read sharpest on warm paper-cream, matching visor & button to the strongest accent thread (Classic Navy Blue, Dark Forest Green, Deep Burgundy, Espresso Brown, or Jet Black); FULL WIDE-CROWN PRODUCTION HOOP SCALE (270-DEGREE WIDE CAP FRAME): extract ONLY the exact embroidered graphic from the attached reference image (discarding all white background and white negative-space openings completely so the cap's cotton twill shows through open areas) and stitch it 1:1 generously across the front crown — occupying ~58%–62% of the crown's vertical height (~5.5cm–5.8cm tall) and spanning 70%–80% of the front crown's horizontal width (~11.5cm–12.8cm wide for horizontal scenes, creatures, and botanical sprays, or ~5.6cm tall proportional scale for compact single icons) with a clean 1.0cm–1.2cm fabric margin above the bottom visor seam, natural crown curvature wrap, realistic needle sink, micro-shadows, zero white halo, and crisp 3D glossy rayon thread relief.
```

---

## 4️⃣ NODE 4 — Ảnh Bìa Nón ➔ Zoom Macro Cận Chỉ Thêu 3D (Etsy Slot #2 — Khóa 100% Nét Tinh Xảo)
- **Đầu vào:** Ảnh xuất ra từ **Node 3**

```text
Extreme macro close-up commercial textile photography zooming tightly at an angled 35-degree perspective onto the front embroidered crown of the exact baseball cap shown in the attached reference image; STRICT CONSISTENCY LOCK: preserve 100% of the exact full-crown embroidered artwork, rich 7–10 layered thread colors, sharp details, cap crown fabric color, and cotton twill weave texture from the attached reference image without adding, removing, simplifying, or altering any detail of the motif; fill ~75% of the frame with the wide embroidered front panel and a subtle hint of the curved visor edge below, with ZERO extra props or background objects; showcase hyper-realistic boutique machine embroidery craftsmanship with multi-directional contour-following tatami thread-painting fills, crisp raised 3D 40wt rayon satin stitches, clean needle perforations sinking into the diagonal cotton twill weave, natural thread sheen, shallow depth of field (85mm f/2.8 macro lens), and soft directional studio window light.
```

---

## 🎨 BONUS 1 — Tạo Phôi Nón Trơn Tách Nền Đưa Vào Canva Làm Bảng Màu (Chạy 1 lần)
*(Đổi mô tả phôi trong ngoặc `[...]` cho 8–10 màu bạn muốn đưa lên Color Chart Canva)*

```text
Clean commercial e-commerce catalog cutout of a completely BLANK unembroidered [5-panel two-tone cap with smooth undivided warm cream cotton twill crown and deep burgundy curved visor and top button], zero logos, zero text, zero props, three-quarter front angle, centered on a pure flat solid #FFFFFF white background with zero cast shadows, uniform studio lighting.
```

---

## 🏭 BONUS 2 — Xuất "Phiếu Kỹ Thuật Gửi Xưởng Thêu" Khi Có Đơn (Khóa Khung Rộng `5.6 × 12.5 cm`)
- **Khi nào dùng:** Chỉ chạy khi mẫu nào **nổ đơn thật trên Etsy**! Đính kèm tấm **Ảnh Bìa Nón (Node 3)** vào prompt này ➔ Xuất phiếu kỹ thuật phẳng chuẩn phần mềm đục thêu **Wilcom (`.DST`)**, ép đúng khung nón rộng **`270° Wide Cap Frame: Cao 5.6 cm × Rộng 12.0–12.5 cm · Cách lưỡi trai 1.0–1.2 cm`**, `14,000–22,000` mũi & `7–10` ô màu chỉ để xưởng không tự ý thu nhỏ hình!

```text
Create a clean, professional manufacturing Embroidery Factory Tech Pack specification sheet on a pure solid #FFFFFF white background based strictly on the attached cap reference image: on the LEFT 60% of the sheet, display the extracted front embroidery artwork as a flat, straight-on 90-degree orthographic 2D spot-color vector master preserving its full artistic refinement and wide horizontal proportions for a 270-degree Wide Cap Frame Wilcom .DST setup (zero perspective distortion, zero fabric texture, razor-sharp closed tonal color zones in 7–10 solid thread colors with >=1.2mm minimum stitchable width, open #FFFFFF negative space with zero background wall fill, and zero micro-confetti specks) accompanied by clean technical dimension arrows indicating "Full-Crown Wide Cap Frame: Height 5.6 cm × Width 12.0–12.5 cm | Target Density: 14,000–22,000 Stitches"; on the TOP RIGHT, show a small reference thumbnail of the finished cap indicating "Bottom Clearance from Visor Seam: 1.0–1.2 cm - Centered Across Wide Front Crown"; on the BOTTOM RIGHT, display a neat row of 7–10 solid rectangular thread color swatches extracted accurately from the artwork labeled with stitch types ("3D Satin Detail / Highlight" vs "Directional Tatami Tonal Fill"); crisp technical layout, clean English labels, zero decorative clutter.
```

---

## 🛠️ BONUS 3 — Prompt "Làm Sạch Nét Vụn Cho Khung Rộng `12.5×5.6cm`" (Không Hoạt Hình Hóa — Cứu File Trước Khi Đục `.DST` `$5`)
- **Khi nào dùng:** Khi có mẫu tinh xảo sẵn nhưng xưởng cần file vector sạch hơn trước khi đục `$5` `.DST` ➔ Đưa ảnh mẫu đó + dán prompt 1 dòng này vào **ChatGPT / Google Flow / TobyFlow** để gom bụi hạt/xước `<0.5mm` về `7–10` lớp màu tonal sắc nét ở kích thước **full khung `12.5×5.6cm`**, giữ **95%+ độ tinh xảo gốc**, tuyệt đối không bị hoạt hình hóa.

```text
Extract ONLY the front graphic from the attached image and refine it into a Wilcom-ready, boutique high-detail 2D spot-color vector master engineered for a full-width 5.6cm × 12.5cm commercial 270-degree wide cap embroidery frame (target 14,000–22,000 stitches, zero factory rejection, ZERO cartoonification): preserve 95%+ of the original artwork's exact recognizable composition, full wide horizontal proportion, sharp anatomy, refined botanical/architectural detail, and luxury aesthetic so it matches the product listing without looking simplified or clipart-like; STRICT WILCOM DST SURFACE CLEANUP RULES: (1) NEVER add thick black cartoon outlines, NEVER chop bodies, and NEVER melt faces or details into blobs; (2) consolidate noisy photographic gradients, fuzzy pixel grain, and chaotic <0.5mm micro-scratches into 7–10 rich, razor-sharp interlocking solid tonal thread-color zones (shadow/midtone/highlight planes >=1.2mm wide at 12.5cm cap width, zero floating confetti specks, zero pseudo-text); (3) strip outer rectangular boxes and solid background walls so open areas stay pure #FFFFFF negative space; OUTPUT: flat straight-on 90-degree orthographic 2D vector art with crisp hard closed edges on a pure solid #FFFFFF white background, ready for clean $5 Wilcom .DST wide-cap digitizing.
```
