# ⚡ TobyFlow Quick-Copy Sheet (Bản Chốt v2.6 — Khóa Khung Chuẩn Xưởng `10.0 × 5.0 cm` (`4×2 in`) Chống Tràn Viền & Giữ Đẹp Boutique)

> [!IMPORTANT]
> **4 Nguyên Tắc Kỹ Thuật Cốt Lõi Của v2.6 (Chữa Bệnh Tràn Viền Nón v2.5 + Giữ Nét Boutique Không Hoạt Hình v2.4):**
> 1. **Khóa chặt khung kẹp chuẩn mọi xưởng thêu nón (`4×2 in` = Tối đa `10.0 cm` ngang × `5.0 cm` cao · Chừa 4 viền vải trống):** Nằm gọn giữa phần phẳng trán nón (`~40%–44%` chiều cao trán × `~48%–54%` bề ngang), bắt buộc **hở trắng cotton `1.5–1.8 cm` trên đường may lưỡi trai**, **trống sạch `38%–42%` chỏm nón & lỗ thoáng khí**, và **hở `>= 2.2–2.5 cm` hai bên** tuyệt đối không chạm đường may hông!
> 2. **Node 1 & 2 chừa `20%` lề trắng + xé bỏ nền mây/tường đặc (`>= 40%` Negative Space):** Hình vector 2D & chỉ thêu 3D phải lọt gọn với **viền trắng trống `15%–20%` ở cả 4 cạnh** và **xóa bỏ thảm mây xám/nền đặc phía sau** để vải nón xuyên qua tự nhiên, giúp tổng mật độ dừng ở mức **`10,000–15,000` mũi** xưởng nào cũng nhận.
> 3. **Điêu khắc mảng màu (`6–8` màu chỉ · nét `>= 1.5 mm`) — Cấm Hoạt Hình Hóa (`ZERO CARTOONIFICATION`):** Cấm biến thành sticker viền đen dày kiểu MS Paint, cấm chặt thân thú, cấm làm chảy mặt. Thay hàng trăm vảy rồng `<1 mm` hay râu mảnh dễ đứt chỉ bằng **các mảng giáp/tầng chỉ xếp lớp sắc nét (`Sculpted Tonal Plates >= 1.5 mm`)** giữ 100% thần thái ngầu & tinh xảo.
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
    A["Ảnh Mẫu Gốc"] --> B["NODE 1: Vector 2D Gọn Khung 10×5cm (Chừa 20% Lề + Xóa Nền Mây)"]
    B --> C["NODE 2: Chỉ Thêu 3D Điêu Khắc 6–8 Màu (>=1.5mm · 10K–15K Mũi)"]
    C --> D["NODE 3: Ảnh Bìa Etsy Khóa Giữa Trán (Hở Vành 1.5–1.8cm · Không Tràn)"]
    D --> E["NODE 4: Zoom Macro Cận Chỉ 35° (Khóa Hở Viền Lưỡi Trai)"]
```

---

## 1️⃣ NODE 1 — Ảnh Ref Gốc ➔ Vector 2D Boutique Khung Chuẩn `10.0×5.0cm` (v2.6 — Chừa `20%` Lề Trắng · Xóa Nền Mây · Cấm Hoạt Hình)
- **Đầu vào:** Tập ảnh mẫu thêu gốc bất kỳ

```text
Analyze ONLY the embroidered graphic in the attached reference photo (ignore the garment, cloth weave, background, and props) and redesign it into a NEW original, boutique-grade 2D vector illustration engineered for a standard 5.0cm × 10.0cm (4×2 inch) center-front cap embroidery hoop with the exact same artistic genre, luxury streetwear/fine-art sophistication, dramatic mood, and winning color story ("same vibe" sibling design — subtly vary pose, angle, or arrangement so it is original, NOT a 1:1 copy); STRICT SAFE-HOOP PROPORTION, ANTI-CARTOON & WILCOM STITCHABILITY RULES: (1) COMPACT 4×2 INCH CAP-HOOP FRAMING & 20% WHITE OUTER MARGIN — compose the motif inside a compact horizontal 1.6:1 to 1.85:1 bounding box (or 4:3 ONLY for a single compact icon/character) occupying at most 65%–70% of the canvas width with at least 15%–20% pure #FFFFFF white empty margin on all four outer edges so it NEVER bleeds to the image borders; (2) ZERO CARTOONIFICATION & MATURE ARTISTIC SHARPNESS — STRICTLY FORBID childish mascot clipart styling, FORBID thick uniform black cartoon marker outlines, FORBID chopping full-body beasts/figures into floating heads, and FORBID melting faces, hands, petals, fur, or architecture into featureless gummy blobs; preserve fierce/graceful mature anatomy, sharp facial/body planes, and crisp structure; (3) SCULPTED TONAL THREAD-PLATES FOR 5.0×10.0CM HOOP (6–8 SOLID THREAD COLORS, 10,000–15,000 STITCHES, >=1.5MM WIDTH) — express rich 3D depth, armor, scales, fur, petals, and drapery using 6–8 harmonious solid spot-color thread tones arranged as razor-sharp interlocking shadow/midtone/highlight tonal plates meeting edge-to-edge without heavy cartoon outlines; consolidate un-stitchable micro-grids (hundreds of tiny <1mm individual dragon/fish scales, hairline floating whiskers, fine cross-hatching, stipple grain, and confetti specks) into clean sculpted overlapping tiers and sharp tapered >=1.5mm anchored strokes (>=3% of graphic height) so a 75/11 cap needle stitches every detail cleanly with zero factory rejection; (4) MANDATORY BORDERLESS & >=40% OPEN NEGATIVE-SPACE UNBOXING — strip away outer rectangular/octagonal box frames AND delete dense solid background cloud carpets, sky walls, or ground blocks so >=40% of the interior and perimeter remains pure #FFFFFF open negative space; (5) ANTI-BLOB CONTRAST & ZERO TEXT — on dark/gothic motifs, weave crisp >=1.5mm tonal highlight planes (antique ivory, champagne gold, silver-grey, or crimson) for 180px mobile clarity; strictly NO letters, words, numbers, or pseudo-script anywhere, keeping key faces slightly off the dead-center vertical axis; OUTPUT: refined borderless 2D vector art with crisp solid spot-color tonal plates, zero gradients, zero fabric texture, centered with generous white margins on a pure flat solid #FFFFFF white background with zero shadows.
```

---

## 2️⃣ NODE 2 — Ảnh 2D Vector ➔ Chỉ Thêu 3D Điêu Khắc `6–8` Màu (`5.0×10.0cm` · Nét `>=1.5mm` · Không Nền Mây)
- **Đầu vào:** Ảnh xuất ra từ **Node 1**

```text
Convert the exact 2D graphic in the attached image 1:1 into an ultra-realistic macro studio cutout of boutique commercial cap machine embroidery calibrated strictly to a standard 5.0cm × 10.0cm (4×2 inch) center-front cap hoop (10,000–15,000 stitches, realistic 40wt rayon thread physics with clean >=1.5mm stitchable column/plate precision — consolidate any accidental <1mm sliver or micro-scale into crisp sculpted satin/tatami tiers without blobby rounding, zero tangled jump-stitch clutter, and never invent text or pseudo-letters), centered on a pure flat solid #FFFFFF white background while preserving at least 15%–20% pure #FFFFFF white empty margin around all four outer edges; STRICT 1:1 STRUCTURE & PALETTE LOCK: do NOT alter, expand, crop, simplify into cartoon clipart, or rearrange any shapes, proportions, open negative-space cutouts, or the 6–8 rich thread colors from the attached 2D graphic; translate interlocking tonal plates into luxury multi-directional contour-following tatami thread-painting fills paired with crisp raised glossy 3D 40wt satin stitches for sharp highlights, horns, claws, stems, and focal edges — NO thick black cartoon patch border, NO dense background cloud/fabric fill, NO cloth backing, NO outer drop shadows, NO checkerboard; crisp die-cut stitched edges and clean #FFFFFF white negative-space openings, flat 90-degree front view.
```

---

## 3️⃣ NODE 3 — Ảnh Chỉ Thêu ➔ Ảnh Bìa Nón Infinitee Top-1 Khóa Khung An Toàn `4×2in` (`5.0×10.0cm` — Cấm Tràn Viền)
- **Đầu vào:** Ảnh xuất ra từ **Node 2**

```text
High-converting Etsy bestseller product photography of a single curved-brim cap in a locked medium-close-up commercial framing (80mm product lens) where the cap fills 72%–75% of the square frame, resting at a clean three-quarter angle on the sleek top disc of a MATTE BEAD-BLASTED SATIN ALUMINUM studio pedestal (crop tightly right below the pedestal top rim so ZERO lower stool legs are visible, and keep the metal surface softly diffused with ZERO harsh white specular mirror glare so 100% of visual attention stays on the cap embroidery) against a warm neutral light-grey studio wall under soft diffused natural daylight; BALANCED MOOD-FIRST INFINITEE CAP MATCHER (pick the SINGLE #1 best match from this exact inventory while obeying CONTRAST VETO: never pick a crown color matching >=25% of outer perimeter threads): ROUTE 1 VINTAGE WASH 6-PANEL CAP (garment-washed distressed cotton twill dad cap with subtle faded vertical center seam and pre-curved visor) — choose FIRST whenever the graphic has a nocturnal, fire-lit, Dark Fantasy, Medieval, Gothic, poker/baroque, or gritty vintage mood whose lighter/metallic/warm threads pop dramatically on dark distressed twill: Faded Charcoal Washed Black, Vintage Washed Army Green, or Washed Navy; ROUTE 2 REGULAR SOLID DARK 6-PANEL CAP (structured smooth cotton twill curved-brim cap, monochrome crown & visor) — choose FIRST whenever the graphic features cozy night-blue, celestial, pale ivory, champagne gold, snow, or sakura pink tones needing a rich dark backdrop: Solid Dark Forest Green or Solid Classic Navy Blue; ROUTE 3 TWO-TONE 5-PANEL CREAM CAP (5-panel pinch-front construction with a wide UNDIVIDED smooth warm off-white cream front crown and contrasting pre-curved stitched visor + matching top button) — choose for daytime Ukiyo-e, ocean waves, multi-character illustrations, botanical meadows, or sepia/earthy scenes that read sharpest on warm paper-cream, matching visor & button to the strongest accent thread (Classic Navy Blue, Dark Forest Green, Deep Burgundy, Espresso Brown, or Jet Black); STRICT 4×2 INCH (10.0CM × 5.0CM MAX) SAFE CENTER-FRONT CAP HOOP ZONE — ZERO CROWN BLEED: extract ONLY the exact embroidered graphic from the attached reference image (discarding all white background and white negative-space openings completely so the cap's cotton twill shows cleanly through open areas) and scale it proportionally to sit STRICTLY inside the flat lower-middle center of the front crown — occupying ONLY ~40%–44% of the front crown's vertical height (~4.8cm–5.0cm tall) and ONLY ~48%–54% of the visible front crown width (~9.0cm–10.0cm wide max, or ~6.5cm–7.5cm wide for compact single icons); MANDATORY 4-SIDE BLANK FABRIC NO-SEW MARGINS (100% FACTORY-HOOPABLE): leave a clearly visible 1.5cm–1.8cm (~16%–18% crown height) completely BLANK unembroidered cotton twill strip above the bottom curved visor seam (ZERO threads touching or near the brim seam), keep the entire upper ~38%–42% curved top dome below the top button and around all stitched eyelets 100% BLANK unembroidered cap fabric (ZERO stitches on the upper dome), and keep wide >=2.2cm–2.5cm completely BLANK unembroidered fabric margins on both left and right sides so ZERO stitches ever touch, cross, or wrap past the left/right side-panel seams; render realistic needle sink, micro-shadows, zero white halo, and crisp 3D glossy 40wt rayon thread relief.
```

---

## 4️⃣ NODE 4 — Ảnh Bìa Nón ➔ Zoom Macro Cận Chỉ Thêu 3D (Etsy Slot #2 — Giữ Nguyên Khoảng Trống Vành Nón)
- **Đầu vào:** Ảnh xuất ra từ **Node 3**

```text
Extreme macro close-up commercial textile photography zooming tightly at an angled 35-degree perspective onto the centered front embroidered hoop zone of the exact baseball cap shown in the attached reference image; STRICT CONSISTENCY & SAFE-MARGIN LOCK: preserve 100% of the exact embroidered artwork, 6–8 layered tonal thread colors, sharp sculpted details, cap crown fabric color, cotton twill weave texture, AND the clearly visible blank unembroidered cotton twill clearance margin separating the bottom of the embroidery from the curved visor seam (NEVER expand or bleed stitches into the brim seam or upper eyelets) without adding, removing, or altering any detail of the motif; fill ~75% of the frame with the centered front-panel embroidery and a subtle hint of the blank lower twill margin and curved visor edge below, with ZERO extra props or background objects; showcase hyper-realistic boutique machine embroidery craftsmanship with multi-directional contour-following tatami thread-painting plates, crisp >=1.5mm raised 3D 40wt rayon satin stitches, clean needle perforations sinking into the diagonal cotton twill weave, natural thread sheen, shallow depth of field (85mm f/2.8 macro lens), and soft directional studio window light.
```

---

## 🎨 BONUS 1 — Tạo Phôi Nón Trơn Tách Nền Đưa Vào Canva Làm Bảng Màu (Chạy 1 lần)
*(Đổi mô tả phôi trong ngoặc `[...]` cho 8–10 màu bạn muốn đưa lên Color Chart Canva)*

```text
Clean commercial e-commerce catalog cutout of a completely BLANK unembroidered [5-panel two-tone cap with smooth undivided warm cream cotton twill crown and deep burgundy curved visor and top button], zero logos, zero text, zero props, three-quarter front angle, centered on a pure flat solid #FFFFFF white background with zero cast shadows, uniform studio lighting.
```

---

## 🏭 BONUS 2 — Xuất "Phiếu Kỹ Thuật Gửi Xưởng Thêu" Khi Có Đơn (Khóa Khung Chuẩn `5.0 × 9.5–10.0 cm`)
- **Khi nào dùng:** Chỉ chạy khi mẫu nào **nổ đơn thật trên Etsy**! Đính kèm tấm **Ảnh Bìa Nón (Node 3)** vào prompt này ➔ Xuất phiếu kỹ thuật phẳng chuẩn phần mềm đục thêu **Wilcom (`.DST`)**, khóa chặt khung nón **`4×2 in: Cao 5.0 cm × Rộng 9.5–10.0 cm · Hở vành lưỡi trai 1.5–1.6 cm · Hở chỏm & hông >= 2.2 cm`**, `10,000–15,000` mũi & `6–8` màu chỉ để xưởng duyệt ngay trong 1 nốt nhạc!

```text
Create a clean, professional manufacturing Embroidery Factory Tech Pack specification sheet on a pure solid #FFFFFF white background based strictly on the attached cap reference image: on the LEFT 60% of the sheet, display the extracted front embroidery artwork as a flat, straight-on 90-degree orthographic 2D spot-color vector master proportioned strictly for a standard 4×2 inch commercial front cap hoop Wilcom .DST setup (zero perspective distortion, zero fabric texture, razor-sharp closed tonal color plates in 6–8 solid thread colors with >=1.5mm minimum stitchable width, >=40% open #FFFFFF negative space with zero dense background sky/cloud carpet, and zero micro-confetti specks) accompanied by clean technical dimension arrows indicating "Standard Safe Front Cap Hoop: Height 5.0 cm × Width 9.5–10.0 cm (Max 4×2 in) | Target Density: 10,000–15,000 Stitches"; on the TOP RIGHT, show a small reference thumbnail of the finished cap with clear safe-margin callouts indicating "Bottom Visor Seam Clearance: 1.5–1.6 cm | Top Dome & Side-Seam Safe Margins >= 2.2 cm (Strictly Centered, Zero Bleed)"; on the BOTTOM RIGHT, display a neat row of 6–8 solid rectangular thread color swatches extracted accurately from the artwork labeled with stitch types ("3D Satin Detail >=1.5mm" vs "Directional Tatami Tonal Plate"); crisp technical layout, clean English labels, zero decorative clutter.
```

---

## 🛠️ BONUS 3 — Prompt "Cứu Mẫu Bị Tràn Viền / Quá Dày Chỉ" Về Chuẩn Khung `10.0×5.0cm` (Chạy Trước Khi Đục `.DST` `$5`)
- **Khi nào dùng:** Khi bạn lỡ gen ra một tấm đẹp (nhưng hơi to/dày vảy/dính mây nền như ca Rồng Vàng `v2.5`) ➔ Đưa ảnh đó + dán prompt 1 dòng này vào **ChatGPT / Google Flow / TobyFlow** để gom `<1mm` vảy vụn & xé sạch mây nền thành `6–8` lớp mảng điêu khắc `>=1.5mm` kèm `20%` lề trắng chuẩn khung **`5.0 × 10.0 cm` (`10K–15K` mũi)** mà **không làm hoạt hình hóa**.

```text
Extract ONLY the front graphic from the attached image and refine it into a Wilcom-ready, boutique high-detail 2D spot-color vector master engineered strictly for a standard 5.0cm × 10.0cm (4×2 inch) commercial center-front cap embroidery hoop (target 10,000–15,000 stitches, zero factory rejection, ZERO cartoonification, ZERO edge bleed): preserve 90%–95% of the original artwork's recognizable luxury composition, mature sharp anatomy, and dramatic aesthetic in a compact 1.6:1–1.85:1 horizontal cap ratio (or 4:3 for compact single icons) centered with at least 15%–20% pure #FFFFFF white outer margin on all four edges; STRICT WILCOM DST CAP-HOOP CLEANUP RULES: (1) NEVER add thick black cartoon marker outlines, NEVER chop bodies into floating heads, and NEVER melt faces or details into blobs; (2) consolidate noisy gradients, <1mm micro-scale grids, hairline floating whiskers, and <0.8mm scratches into 6–8 razor-sharp interlocking solid tonal thread-color plates and tapered >=1.5mm anchored strokes (zero floating confetti specks, zero pseudo-text); (3) strip outer box frames and dense background cloud/sky/wall carpets so >=40% open areas stay pure #FFFFFF negative space; OUTPUT: flat straight-on 90-degree orthographic 2D vector art with crisp hard closed edges and generous white padding on a pure solid #FFFFFF white background, ready for instant $5 Wilcom .DST front-cap digitizing.
```
