# ⚡ TobyFlow Quick-Copy Sheet (Bản Chốt v2.4 — Tối Ưu Đường Chỉ Xưởng Thêu Nón `5.0cm` Chống Từ Chối Thêu & Eye-Tracking)

> [!IMPORTANT]
> **4 Luật Sắt Chống Xưởng Từ Chối Thêu Trên Trán Nón `5.0cm` (Mới ở v2.4):**
> 1. **Giảm 60% chi tiết vụn (`8,000–12,000` mũi tối đa):** Ảnh gốc hoodie dài `20–25cm` (`50K–120K` mũi) khi thu nhỏ 4 lần lên nón `5.0cm` sẽ bị bết chỉ — Node 1 ép zoom vào 1–2 chủ thể chính, bỏ nét gạch bóng (`hatching`), vân tóc/lá vụn và chi tiết mặt nhỏ.
> 2. **Khóa cứng `4–6` màu chỉ đặc (Spot Colors):** Gộp các tông màu gần giống nhau thành mảng kín gọn gàng để máy thêu không bị cắt nối chỉ liên tục.
> 3. **Độ dày nét & khe hở tối thiểu `>= 1.8–2.0 mm` (`3%–4%` chiều cao hình):** Mọi viền và nét nhấn đều dày dặn để kim `75/11` chạy cột Satin `40wt` xuyên keo dựng trán nón ngon lành.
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
    A["Ảnh Mẫu Gốc"] --> B["NODE 1: Vector 2D Tối Giản (8K-12K mũi · >=1.8mm)"]
    B --> C["NODE 2: Chỉ Thêu 3D 40wt Ít Mũi"]
    C --> D["NODE 3: Ảnh Bìa Etsy (Slot 1 · Chuẩn 5.0cm)"]
    D --> E["NODE 4: Zoom Macro (Slot 2)"]
```

---

## 1️⃣ NODE 1 — Ảnh Ref Gốc ➔ 2D Vector Tối Giản Chuẩn Nón `5.0cm` (v2.4 — `8K–12K` Mũi · Nét `>=1.8mm` · `4–6` Màu)
- **Đầu vào:** Tập ảnh mẫu thêu gốc bất kỳ

```text
Analyze ONLY the embroidered graphic in the attached reference photo (ignore the garment, cloth weave, background, and props) and redesign it into a NEW original, simplified cap-ready 2D flat vector illustration with the same core theme, artistic mood, and winning color story ("same vibe" sibling design — vary pose or composition so it is original, NOT a 1:1 copy); STRICT 5.0CM CAP-STITCH FEASIBILITY & EYE-TRACKING RULES: (1) AGGRESSIVE CAP-SCALE SIMPLIFICATION (TARGET 8,000–12,000 STITCHES MAX, 60% LESS DETAIL THAN HOODIE GRAPHICS) — zoom in on 1–2 bold hero focal subjects and strip away tiny secondary clutter, distant micro-scenery, thin hair strands, tiny leaves, and crowded props; NEVER use fine hatching, cross-hatching, woodcut micro-lines, sketchy pen strokes, stippling, delicate filigree, or isolated confetti dots; simplify small faces and hands into clean iconic minimalist silhouettes (zero tiny eyes, lips, or fingers); (2) CHUNKY >=1.8MM STROKE GEOMETRY & 4–6 SPOT COLORS MAX — limit the entire palette strictly to 4–6 flat solid thread colors (merge similar shading tones into single bold closed color blocks) where every outline, accent stroke, and negative-space gap is visibly thick and chunky (at least 3%–4% of total graphic height, equivalent to >=1.8mm–2.0mm real satin stitch width at 5.0cm cap height) so any commercial cap embroidery factory can stitch it cleanly with zero rejection; (3) MANDATORY BORDERLESS & OPEN NEGATIVE-SPACE UNBOXING — NEVER enclose the artwork in a rectangular box frame OR a solid oval/wall background blob; strip outer borders and empty walls/skies so open areas remain pure #FFFFFF negative space; (4) ANTI-BLOB BOLD CONTRAST — NEVER render single-shade dark-on-dark ink blots; on dark/gothic motifs, use bold chunky contrasting blocks or thick >=2.0mm highlight contours (antique ivory, champagne gold, silver-grey, or crimson — NEVER thin filigree) so the design pops at 180px mobile thumbnail size; (5) ZERO TEXT & HORIZONTAL CAP RATIO — strictly NO letters, numbers, or pseudo-script anywhere (leave books, scrolls, cards, or mats as clean solid color blocks) and NO out-of-context icons; enforce a horizontal 4:3 to 3:2 wider-than-tall cap bounding box with key faces slightly off the dead-center vertical axis; OUTPUT: clean bold borderless 2D flat vector art, solid spot-color fills, zero gradients, zero fabric texture, centered on a pure flat solid #FFFFFF white background with zero shadows.
```

---

## 2️⃣ NODE 2 — Ảnh 2D Vector ➔ Chỉ Thêu 3D Chuẩn Xưởng Mật Độ Thấp (v2.4 — Chỉ `40wt` Dày `>=1.8mm`)
- **Đầu vào:** Ảnh xuất ra từ **Node 1**

```text
Convert the exact 2D graphic in the attached image 1:1 into an ultra-realistic macro studio cutout of commercial cap-scale machine embroidery (calibrated strictly to real 5.0cm cap hoop stitch physics: chunky >=1.8mm–2.0mm 40wt thread column width and clean 8,000–12,000 low-density production stitch count — bolden or merge any accidental thin sliver into clean stitchable columns, zero microscopic threads, zero tangled jump-stitch clutter, and never invent text or pseudo-letters), isolated on a pure flat solid #FFFFFF white background; STRICT STRUCTURE & PALETTE LOCK: do NOT alter, add, redraw, or rearrange the overall shapes, negative-space openings, proportions, or 4–6 solid thread colors from the attached 2D graphic; convert flat color zones into tactile 3D rayon embroidery threads using wide, boldly raised glossy 3D satin stitch columns for thick outlines and accent strokes, and smooth, clean directional tatami fill stitches for larger color blocks, showing realistic individual 40wt thread scale and natural rayon sheen; NO background fabric, NO cloth backing, NO outer drop shadows, NO checkerboard — crisp die-cut stitched edges and clean white negative-space cutouts on solid #FFFFFF white, flat 90-degree front view.
```

---

## 3️⃣ NODE 3 — Ảnh Chỉ Thêu ➔ Ảnh Bìa Nón Top-1 Infinitee (v2.4 — Khử Chói Ghế + Tỷ Lệ Chỉ `5.0cm` Thật)
- **Đầu vào:** Ảnh xuất ra từ **Node 2**

```text
High-converting Etsy bestseller product photography of a single curved-brim cap in a locked medium-close-up commercial framing (80mm product lens) where the cap fills 72%–75% of the square frame, resting at a clean three-quarter angle on the sleek top disc of a MATTE BEAD-BLASTED SATIN ALUMINUM studio pedestal (crop tightly right below the pedestal top rim so ZERO lower stool legs are visible, and keep the metal surface softly diffused with ZERO harsh white specular mirror glare so 100% of visual attention stays on the cap embroidery) against a warm neutral light-grey studio wall under soft diffused natural daylight; BALANCED MOOD-FIRST INFINITEE CAP MATCHER (pick the SINGLE #1 best match from this exact inventory while obeying CONTRAST VETO: never pick a crown color matching >=25% of outer perimeter threads): ROUTE 1 VINTAGE WASH 6-PANEL CAP (garment-washed distressed cotton twill dad cap with subtle faded vertical center seam and pre-curved visor) — choose FIRST whenever the graphic has a nocturnal, fire-lit, Dark Fantasy, Medieval, Gothic, poker/baroque, or gritty vintage mood whose lighter/metallic/warm threads pop dramatically on dark distressed twill: Faded Charcoal Washed Black, Vintage Washed Army Green, or Washed Navy; ROUTE 2 REGULAR SOLID DARK 6-PANEL CAP (structured smooth cotton twill curved-brim cap, monochrome crown & visor) — choose FIRST whenever the graphic features cozy night-blue, celestial, pale ivory, champagne gold, snow, or sakura pink tones needing a rich dark backdrop: Solid Dark Forest Green or Solid Classic Navy Blue; ROUTE 3 TWO-TONE 5-PANEL CREAM CAP (5-panel pinch-front construction with a wide UNDIVIDED smooth warm off-white cream front crown and contrasting pre-curved stitched visor + matching top button) — choose for daytime Ukiyo-e, ocean waves, multi-character illustrations, or sepia/earthy scenes with dark outlines that read sharpest on warm paper-cream, matching visor & button to the strongest accent thread (Classic Navy Blue, Dark Forest Green, Deep Burgundy, Espresso Brown, or Jet Black); REAL PRODUCTION HOOP SCALE: extract ONLY the exact embroidered graphic from the attached reference image (discarding all white background and white negative-space openings completely so the cap's cotton twill shows through open areas) and stitch it 1:1 onto the front crown occupying ~50% of the crown's vertical height (~5.0cm tall, max ~9.5cm wide) with a clean 1.4cm blank fabric margin above the bottom visor seam, preserving bold factory-stitchable >=1.8mm 40wt satin and tatami thread scale (never shrinking into microscopic print-like lines), realistic needle sink, micro-shadows, zero white halo, and crisp 3D glossy thread relief.
```

---

## 4️⃣ NODE 4 — Ảnh Bìa Nón ➔ Zoom Macro Cận Chỉ Thêu 3D (Etsy Slot #2)
- **Đầu vào:** Ảnh xuất ra từ **Node 3**

```text
Extreme macro close-up commercial textile photography zooming tightly at an angled 35-degree perspective onto the front embroidered crown of the exact baseball cap shown in the attached reference image; STRICT CONSISTENCY LOCK: preserve 100% of the exact embroidered artwork, bold 4–6 thread colors, cap crown fabric color, and cotton twill weave texture from the attached reference image without adding, removing, or altering any shape or inventing tiny micro-lines; fill ~75% of the frame with the embroidered front panel and a subtle hint of the curved visor edge below, with ZERO extra props or background objects; showcase hyper-realistic, clean factory-grade machine embroidery craftsmanship with bold >=1.8mm glossy 3D 40wt rayon satin columns, smooth untangled directional tatami fill stitches, crisp needle perforations sinking into the diagonal cotton twill weave, natural thread sheen, shallow depth of field (85mm f/2.8 macro lens), and soft directional studio window light.
```

---

## 🎨 BONUS 1 — Tạo Phôi Nón Trơn Tách Nền Đưa Vào Canva Làm Bảng Màu (Chạy 1 lần)
*(Đổi mô tả phôi trong ngoặc `[...]` cho 8–10 màu bạn muốn đưa lên Color Chart Canva)*

```text
Clean commercial e-commerce catalog cutout of a completely BLANK unembroidered [5-panel two-tone cap with smooth undivided warm cream cotton twill crown and deep burgundy curved visor and top button], zero logos, zero text, zero props, three-quarter front angle, centered on a pure flat solid #FFFFFF white background with zero cast shadows, uniform studio lighting.
```

---

## 🏭 BONUS 2 — Xuất "Phiếu Kỹ Thuật Gửi Xưởng Thêu" Khi Có Đơn (Factory Embroidery Tech Pack)
- **Khi nào dùng:** Chỉ chạy khi mẫu nào **nổ đơn thật trên Etsy**! Đính kèm tấm **Ảnh Bìa Nón (Node 3)** vào prompt này ➔ Nó tự động bóc tách lại hình phẳng chính diện chuẩn phần mềm đục thêu **Wilcom (`.DST`)**, khóa `4–6` màu chỉ, độ dày `>=1.8mm`, mật độ `8,000–12,000` mũi và kẻ sẵn thước đo `Cao 5.0 cm · Rộng tối đa 9.5 cm · Cách lưỡi trai 1.4 cm` gửi thẳng cho xưởng làm chuẩn 100%!

```text
Create a clean, professional manufacturing Embroidery Factory Tech Pack specification sheet on a pure solid #FFFFFF white background based strictly on the attached cap reference image: on the LEFT 60% of the sheet, display the extracted front embroidery artwork simplified cleanly into a flat, straight-on 90-degree orthographic 2D solid-color vector master optimized for curved cap frame Wilcom .DST digitizing (zero perspective distortion, zero fabric texture, razor-sharp hard closed edges, simplified strictly to 4–6 solid thread colors with bold >=1.8mm–2.0mm minimum line/column thickness, >=1.8mm minimum gap clearance, and zero micro-lines or confetti dots) accompanied by clean technical dimension arrows indicating "Max Height: 5.0 cm | Max Width: 9.5 cm | Target Density: 8,000–12,000 Stitches (Cap Frame Safe)"; on the TOP RIGHT, show a small reference thumbnail of the finished cap indicating "Bottom Clearance from Visor Seam: 1.4 cm - Centered on Front Crown"; on the BOTTOM RIGHT, display a neat row of 4–6 solid rectangular thread color swatches extracted from the artwork labeled with stitch types ("Bold Satin Column >=1.8mm" vs "Clean Tatami Fill"); crisp technical layout, clean English labels, zero decorative clutter.
```

---

## 🛠️ BONUS 3 — Prompt "Cứu Mẫu Cũ Quá Phức Tạp" Khi Xưởng Từ Chối Thêu (Đơn Giản Hóa 60% Đường Chỉ Chuẩn Đục File Wilcom `.DST`)
- **Khi nào dùng:** Khi có mẫu cũ lỡ đăng lên Etsy rồi nhưng xưởng báo *"nhiều đường chỉ quá, từ chối thêu"* ➔ Đưa thẳng ảnh mẫu đó + dán prompt 1 dòng này vào **ChatGPT / Google Flow / TobyFlow** để gom mảng giảm 60% chi tiết vụn về chuẩn `4–6` màu · `>= 1.8mm` mà vẫn giữ đúng nhận diện listing trước khi gửi đục file `$5` `.DST`.

```text
Extract ONLY the front graphic from the attached image and simplify it into a factory-stitchable, low-density 2D flat vector master engineered strictly for a 5.0cm tall curved baseball cap embroidery hoop (target 8,000–12,000 stitches max, zero factory rejection): preserve the exact recognizable silhouette, core subject pose, and overall color impression so it matches the original product listing, while aggressively merging tiny fragmented details, thin lines, fine hatching, gradients, and micro-textures by 60% into clean, bold, closed spot-color blocks; STRICT WILCOM DST DIGITIZING RULES: (1) limit palette strictly to 4–6 solid flat thread colors total; (2) thicken every kept outline and detail column to at least 3%–4% of total graphic height (equivalent to >=1.8mm–2.0mm real satin stitch width at 5.0cm height) with >=1.8mm clean negative-space gaps between shapes, and delete all un-stitchable splinters, confetti dots, tiny facial lines, or pseudo-text; (3) keep open background areas as pure #FFFFFF negative space (no rectangular box border, no fabric texture, no shadows); OUTPUT: flat straight-on 90-degree orthographic 2D vector art with razor-sharp hard edges on a pure solid #FFFFFF white background, ready for instant $5 Wilcom .DST cap digitizing.
```
