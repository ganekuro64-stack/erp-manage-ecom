# ⚡ TobyFlow Quick-Copy Sheet (Bản Chốt v2.3 — Tối Ưu Eye-Tracking & Mobile CTR)

> [!IMPORTANT]
> **Nhắc nhở 1 giây trên giao diện TobyFlow:** Nhớ **gạt BẬT công tắc `No Watermark`** ở thanh dưới cùng góc phải TobyFlow để ảnh xuất ra sạch 100% không dính ngôi sao `✦` của Gemini nhé!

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
    A["Ảnh Mẫu Gốc"] --> B["NODE 1: 2D Vector"]
    B --> C["NODE 2: Chỉ Thêu 3D"]
    C --> D["NODE 3: Ảnh Bìa Etsy (Slot 1)"]
    D --> E["NODE 4: Zoom Macro (Slot 2)"]
```

---

## 1️⃣ NODE 1 — Ảnh Ref Gốc ➔ 2D Vector "Same Vibe" (v2.3 — Phá Hộp + Không Gian Âm Bản + Chống Bệt Đen)
- **Đầu vào:** Tập ảnh mẫu thêu gốc bất kỳ

```text
Analyze ONLY the embroidered graphic in the attached reference photo (ignore the garment, cloth weave, background, and props) and create a NEW original 2D flat vector illustration with the exact same artistic style, historical/cultural mood, and winning color story ("same vibe" sibling design — subtly vary pose, props, or composition so it is original, NOT a 1:1 copy); STRICT CAP-ENGINEERING & EYE-TRACKING RULES: (1) MANDATORY BORDERLESS & OPEN NEGATIVE-SPACE UNBOXING — NEVER enclose the artwork in a rectangular box frame OR a solid oval/kidney sticker-like background wall blob! Strip away outer box borders and empty solid walls/skies so the main focal characters and foreground scenic elements (rocks, waves, branches, furniture, clouds) form a sculptural, breathable cutout silhouette where open sky/wall areas stay pure #FFFFFF background negative space; (2) ANTI-BLOB INTERNAL CONTRAST — NEVER render 100% single-shade dark-on-dark or black-on-black motifs that turn into an unreadable ink blot from afar; if the motif is gothic/dark/monochrome, weave crisp contrasting highlight threads (antique ivory, champagne gold, silver-grey, or crimson accents) into internal linework and symbols so every detail pops at 180px mobile thumbnail size; (3) ZERO TEXT & ZERO GIBBERISH — strictly NO letters, words, numbers, or pseudo-script anywhere on mats, books, scrolls, or cards (use pure geometric/ornamental linework instead) and NO out-of-context icons like musical notes; (4) Mandatory horizontal cap framing (4:3 to 3:2 wider-than-tall bounding box, NEVER a tall vertical portrait), keep small faces slightly off the dead-center vertical axis with bold clean features, and add subtle warm/light outer contours on dark edges plus crisp dark/slate contours on white edges; OUTPUT: clean borderless 2D flat vector art, solid color fills, zero gradients, zero fabric texture, centered on a pure flat solid #FFFFFF white background with zero shadows.
```

---

## 2️⃣ NODE 2 — Ảnh 2D Vector ➔ Chỉ Thêu 3D Tách Rời Sạch Nền (v2.3)
- **Đầu vào:** Ảnh xuất ra từ **Node 1**

```text
Convert the exact 2D graphic in the attached image 1:1 into an ultra-realistic macro studio cutout of commercial machine embroidery (calibrated to real 5.0cm cap embroidery stitch thickness, minimum 1.5mm thread column width — bolden hairline details into real stitchable threads and never invent text or pseudo-letters), isolated on a pure flat solid #FFFFFF white background; STRICT STRUCTURE LOCK: do NOT alter, add, redraw, or rearrange any shapes, symbols, negative-space openings, proportions, or colors from the attached 2D graphic; convert flat color zones into tactile 3D rayon embroidery threads using raised glossy 3D satin stitches for outlines, internal highlights, and fine details, and dense directional tatami fill stitches for larger areas, showing visible individual thread fibers and natural rayon sheen; NO background fabric, NO cloth backing, NO outer drop shadows, NO checkerboard — crisp die-cut stitched edges and clean white negative-space cutouts on solid #FFFFFF white, flat 90-degree front view.
```

---

## 3️⃣ NODE 3 — Ảnh Chỉ Thêu ➔ Ảnh Bìa Nón Top-1 Infinitee (v2.3 — Khử Chói Ghế + Zoom 74% Mobile + Đa Dạng Màu Phôi)
- **Đầu vào:** Ảnh xuất ra từ **Node 2**

```text
High-converting Etsy bestseller product photography of a single curved-brim cap in a locked medium-close-up commercial framing (80mm product lens) where the cap fills 72%–75% of the square frame, resting at a clean three-quarter angle on the sleek top disc of a MATTE BEAD-BLASTED SATIN ALUMINUM studio pedestal (crop tightly right below the pedestal top rim so ZERO lower stool legs are visible, and keep the metal surface softly diffused with ZERO harsh white specular mirror glare so 100% of visual attention stays on the cap embroidery) against a warm neutral light-grey studio wall under soft diffused natural daylight; BALANCED MOOD-FIRST INFINITEE CAP MATCHER (pick the SINGLE #1 best match from this exact inventory while obeying CONTRAST VETO: never pick a crown color matching >=25% of outer perimeter threads): ROUTE 1 VINTAGE WASH 6-PANEL CAP (garment-washed distressed cotton twill dad cap with subtle faded vertical center seam and pre-curved visor) — choose FIRST whenever the graphic has a nocturnal, fire-lit, Dark Fantasy, Medieval, Gothic, poker/baroque, or gritty vintage mood whose lighter/metallic/warm threads pop dramatically on dark distressed twill: Faded Charcoal Washed Black, Vintage Washed Army Green, or Washed Navy; ROUTE 2 REGULAR SOLID DARK 6-PANEL CAP (structured smooth cotton twill curved-brim cap, monochrome crown & visor) — choose FIRST whenever the graphic features cozy night-blue, celestial, pale ivory, champagne gold, snow, or sakura pink tones needing a rich dark backdrop: Solid Dark Forest Green or Solid Classic Navy Blue; ROUTE 3 TWO-TONE 5-PANEL CREAM CAP (5-panel pinch-front construction with a wide UNDIVIDED smooth warm off-white cream front crown and contrasting pre-curved stitched visor + matching top button) — choose for daytime Ukiyo-e, ocean waves, multi-character illustrations, or sepia/earthy scenes with dark outlines that read sharpest on warm paper-cream, matching visor & button to the strongest accent thread (Classic Navy Blue, Dark Forest Green, Deep Burgundy, Espresso Brown, or Jet Black); REAL PRODUCTION HOOP SCALE: extract ONLY the exact embroidered graphic from the attached reference image (discarding all white background and white negative-space openings completely so the cap's cotton twill shows through open areas) and stitch it 1:1 onto the front crown occupying ~50% of the crown's vertical height (~5.0cm tall) with a clean 1.4cm blank fabric margin above the bottom visor seam, realistic needle sink, micro-shadows, zero white halo, and crisp 3D glossy thread relief.
```

---

## 4️⃣ NODE 4 — Ảnh Bìa Nón ➔ Zoom Macro Cận Chỉ Thêu 3D (Etsy Slot #2)
- **Đầu vào:** Ảnh xuất ra từ **Node 3**

```text
Extreme macro close-up commercial textile photography zooming tightly at an angled 35-degree perspective onto the front embroidered crown of the exact baseball cap shown in the attached reference image; STRICT CONSISTENCY LOCK: preserve 100% of the exact embroidered artwork, thread colors, cap crown fabric color, and cotton twill weave texture from the attached reference image without adding, removing, or altering any detail of the motif; fill ~75% of the frame with the embroidered front panel and a subtle hint of the curved visor edge below, with ZERO extra props or background objects; showcase hyper-realistic tactile machine embroidery craftsmanship with individual glossy 3D rayon satin and directional tatami threads, crisp needle perforations sinking into the diagonal cotton twill weave, natural thread sheen, shallow depth of field (85mm f/2.8 macro lens), and soft directional studio window light.
```

---

## 🎨 BONUS 1 — Tạo Phôi Nón Trơn Tách Nền Đưa Vào Canva Làm Bảng Màu (Chạy 1 lần)
*(Đổi mô tả phôi trong ngoặc `[...]` cho 8–10 màu bạn muốn đưa lên Color Chart Canva)*

```text
Clean commercial e-commerce catalog cutout of a completely BLANK unembroidered [5-panel two-tone cap with smooth undivided warm cream cotton twill crown and deep burgundy curved visor and top button], zero logos, zero text, zero props, three-quarter front angle, centered on a pure flat solid #FFFFFF white background with zero cast shadows, uniform studio lighting.
```

---

## 🏭 BONUS 2 — Xuất "Phiếu Kỹ Thuật Gửi Xưởng Thêu" Khi Có Đơn (Factory Embroidery Tech Pack)
- **Khi nào dùng:** Chỉ chạy khi mẫu nào **nổ đơn thật trên Etsy**! Đính kèm tấm **Ảnh Bìa Nón (Node 3)** vào prompt này ➔ Nó tự động bóc tách lại hình phẳng chính diện chuẩn phần mềm đục thêu **Wilcom (`.DST`)**, kẻ sẵn thước đo `Cao 5.0 cm`, `Cách lưỡi trai 1.4 cm` và bảng các ô màu chỉ (`Satin / Tatami`) gói gọn trong **1 tờ duy nhất** gửi thẳng qua Zalo/Web cho xưởng Infinitee làm chuẩn 100% không cần giải thích nhiều!

```text
Create a clean, professional manufacturing Embroidery Factory Tech Pack specification sheet on a pure solid #FFFFFF white background based strictly on the attached cap reference image: on the LEFT 60% of the sheet, display the extracted front embroidery artwork as a flat, straight-on 90-degree orthographic 2D solid-color vector master (zero perspective distortion, zero fabric texture, crisp hard edges optimized for Wilcom DST digitizing, limited to 6–8 clean solid thread colors with >=1.5mm minimum line thickness) accompanied by clean technical dimension arrows indicating "Max Height: 5.0 cm" and proportional width; on the TOP RIGHT, show a small reference thumbnail of the finished cap indicating "Bottom Clearance from Visor Seam: 1.4 cm - Centered on Front Crown"; on the BOTTOM RIGHT, display a neat row of solid rectangular thread color swatches extracted accurately from the artwork labeled with stitch types ("Satin Outline / Detail" vs "Tatami Fill"); crisp technical layout, clean English labels, zero decorative clutter.
```
