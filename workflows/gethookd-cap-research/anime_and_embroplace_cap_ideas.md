# Báo Cáo Cào Idea Hình Thêu Anime & Phong Cách Embroplace (Chuyển Đổi Lên Nón)

**Nguồn dữ liệu:**
- GetHookd Meta Ad-Intelligence (`https://app.gethookd.ai/api/mcp/v1`) — tổng chi phí cào đợt này: `~0.25 credits` (còn lại: `291.72 credits`).
- Phân tích trực tiếp toàn bộ catalog `embroplace.com` (82 mẫu / 9 bộ sưu tập), `shopartisticstitch.com` và `bosuman.com`.

> [!NOTE]
> Tất cả link GetHookd bên dưới là `share_url` vĩnh viễn (không bao giờ hết hạn sau 24h). Khi muốn lấy ảnh pixel gốc của bất kỳ `ad_id` nào để đẩy vào pipeline `/etsy-cap-embroidery`, chỉ cần gọi `get_ad_media(ad_id)` (**0 credit**).

---

## 1. Giải Phẫu Toàn Bộ Catalog `embroplace.com` (82 Mẫu ➔ Lọc Nhóm Đưa Lên Nón Đẹp Nhất)

`embroplace.com` chia thành 8 nhóm chủ đề chính (tổng 82 thiết kế). Dưới đây là các nhóm **chuyển sang khung thêu nón ngang `~5.0 cm` (`4:3`–`3:2`) đạt tỷ lệ đẹp nhất**:

| Bộ sưu tập trên `embroplace.com` | Số mẫu | Mẫu tiêu biểu cực hợp lên nón (bỏ khung vuông, giữ silhouette thoáng) | Phôi Nón Infinitee Khuyên Dùng |
| :--- | :---: | :--- | :--- |
| **THE JAPAN FAN** (`the-japan-enthusiast`) | 22 | • `TWO KOI FISH` (`/products/two-koi-fish`)<br>• `CHERRY BLOSSOM` (`/products/cherry-blossom`)<br>• `TWO CATS FIGHTING AGAINST THE SILHOUETTE OF THE MOON` (`/products/emb-72-two-cats`)<br>• `Mount Fuji Japan` (`/products/premium-t-shirt-oversized-vintage-white-l-mount-fuji-japan`)<br>• `Samurai Near A Torii Gate` (`/products/premium-t-shirt-oversized-vintage-white-l-samurai-near-a-torii-gate-in-a-bamboo-grove`)<br>• `The Great Wave off Kanagawa (small)`<br>• `Japanese Street And Car` · `Lofi Airplane And Skyscrapers` | **Route 3** (5-Panel Kem phối Navy / Forest Green) hoặc **Route 2** (Solid Classic Navy) |
| **THE FANTASY LOVER** (`the-fantasy-lover`) | 11 | • `THE KNIGHT’S QUEST` (`/products/the-knight-s-quest`)<br>• `MEDIEVAL KNIGHT` (`/products/medieval-knight-1`)<br>• `DRAGON AND WARRIORS` (`/products/dragon-and-warriors`)<br>• `THE DRAGON'S WRATH` (`/products/the-dragons-wrath`)<br>• `THE FINAL BOSS` (`/products/the-final-boss`)<br>• `MINI BRIGHT FANTASY` (`/products/mini-bright-fantasy-1`) | **Route 1** (Vintage Washed Charcoal / Army Green / Washed Black) |
| **THE ART ADMIRER** (`the-art-admirer`) | 32 | • `DEATH ON THE PALE HORSE` (`/products/death-on-the-pale-horse`)<br>• `MEMENTO MORI` (`/products/memento-mori`)<br>• `CUPID WITH A PISTOL ON TOP OF A MOUNTAIN OF SKULLS`<br>• `Vase With Fifteen Sunflowers` · `STAŃCZYK` · `Mona Lisa` | **Route 1** (Washed Charcoal) hoặc **Route 3** (5-Panel Kem phối Espresso / Burgundy) |
| **THE NATURE & OUTDOOR LOVER** | 14 | • `LONG-EARED OWL ON A BARE TREE BRANCH`<br>• `MALLARD DUCKS` · `PHEASANT` · `GERMAN SHORTHAIRED POINTER`<br>• `The Spirit Of The Wilderness` | **Route 1** (Army Green / Khaki) hoặc **Route 3** (5-Panel Kem + Forest Green) |
| **THE SPORTS, GAMES & SUMMER LOVER** | 19 | • `CATS PLAYING POKER` (`/products/cats-playing-cards`)<br>• `CUSTOM COCKTAIL COLLECTION` (`/products/custom-cocktail-collection`)<br>• `THE SERVE` (`/products/serve`) · `RESPAWN` (`/products/respawn`) | **Route 3** (5-Panel Kem phối Deep Burgundy / Forest Green / Navy) |

---

## 2. Nhóm Brand Anime Embroidery & Japanese Streetwear Đang Chạy Ads Trên GetHookd

| Thương hiệu & Website | GetHookd `brand_id` | Active Ads | Phong cách Hình Thêu & Độ Hợp Lên Nón | Mẫu Ad & Link Vĩnh Viễn (GetHookd / Store) |
| :--- | :---: | :---: | :--- | :--- |
| **Artistic Stitch**<br>https://shopartisticstitch.com | `1104694` | **105** | **Trùm Anime Embroidery Hoodie/Shirt:** Hình thêu ngực/trước cực sắc nét theo các arc hot nhất (*JJK Sukuna vs Gojo*, *Demon Slayer Destroy*, *DBZ Z Fighters*, *Gon's Rage HxH*, *Zoro King of Hell*, *Luffy Scar*, *Levi*, *Sky Bison*, *Hashira*). Tách cụm icon/mắt/vũ khí/cảnh ngang đưa lên nón rất ăn tiền. | • `252540327` ([DBZ Z Fighters - Scaling](https://app.gethookd.ai/share/ad/252540327?signature=c560e3136e6a5d38e309208ee6c6b9bf69aa319b50cd55454c09c0978bffe83b))<br>• `252540383` ([Demon Slayer Destroy](https://app.gethookd.ai/share/ad/252540383?signature=82fb5114cbe43d056cc7e5f582c73eb29300ffe6cef7a6bb51fc88d18ae75c2b))<br>• `252540433` ([JJK Sukuna vs Gojo](https://app.gethookd.ai/share/ad/252540433?signature=ec92f4aa6e9468d2aec755abf05e464f6e2815b2a07f07606a47b83e1eeeeada))<br>• `252277793` ([Gon's Rage Hoodie](https://app.gethookd.ai/share/ad/252277793?signature=a343b29f478e5bcd9b32273d72558103f61c9f2076a9376d894d9812c36b1b21)) |
| **Bosuman Apparel**<br>https://bosuman.com | `7092280` | **26** | **Anime / Japanese Folklore Embroidery (có làm cả nón `Oni Hat`):** *Kitsune*, *Oni*, *Tsuki no Kitsune*, *Nihonto (katana)*, *Reincarnated as a Dragon*, *The Snake*, *Shiba (Sheebs)*, *Yu Yu Hakusho*. Hình thêu mảng gọn, tương phản cao, lên nón cực chuẩn. | • `131191873` ([Kitsune Hoodie — **Score 92 Winning, chạy 207 ngày!**](https://app.gethookd.ai/share/ad/131191873?signature=51d69ef99b5c2dd94bca3dc63c28f63909622c3234a1d76428e0206df94d08f9))<br>• Store: [Oni Hat](https://bosuman.com/products/oni-hat) · [Tsuki no Kitsune](https://bosuman.com/products/tsuki-no-kitsune) · [Nihonto](https://bosuman.com/products/nihonto) |
| **Animescollection**<br>https://animescollection.com | `163126` | **17** | Anime streetwear (*Dandadan*, *One Piece Luffy*) chạy bền >111 ngày. | • `149997979` ([Dandadan - Scaling, 111 ngày](https://app.gethookd.ai/share/ad/149997979?signature=5f8d187afa577f08a62c13c34019fcc8b46d4381beaa52daf45ea56d5eced4e2))<br>• `149997885` ([One Piece Luffy - 111 ngày](https://app.gethookd.ai/share/ad/149997885?signature=a47b069b20671ae823465dbbe846c583eb5737a8f92b056ca8181a93977dc3c0)) |
| **Zenin Clothing**<br>https://zenin.co.in | `4165873` | **162** | Anime streetwear đậm chất *Berserk*, *JJK (Toji/Sukuna)*, *Naruto/Akatsuki/Gaara*, *One Piece Zoro*, *AOT*, *Ryujin Dragon*. | • `205780122` ([Gaara - Scaling, 56 ngày](https://app.gethookd.ai/share/ad/205780122?signature=d19272bb12f2e79f3fb52b3f494481c818e570f49d170ff8eee1ee74e8eebf14))<br>• `252331856` ([Ryujin Dragon](https://app.gethookd.ai/share/ad/252331856?signature=31c89e5f93d6df0ab87adac83f063314e8cb3a299de12ec6463a97e16f9ea00c)) |
| **Fudoshin**<br>https://fudoshin.co | `170208` | **156** | **Subtle Anime Symbols** (mây đỏ Akatsuki, dấu ấn *Berserk/Cursed*, *Black Clover Antimagic*, *HxH Lucilfer*) trên đồ võ thuật/streetwear — cực hợp làm **icon thêu tối giản trên nón**. | • `210635885` ([Red Cloud - Scaling, 48 ngày](https://app.gethookd.ai/share/ad/210635885?signature=06d72810932ad4f2d54e7bc71a152cb8d01160d48144a29eca8a05ceb8ca5ea0)) |
| **GoldenRaz** | `13478715` | **261** | Top #1 về số lượng ads khớp cả `embroidery art` (165), `embroidered hoodie` (125), `embroidered sweatshirt` (67), `anime embroidered` (17). | Explore trực tiếp trên web GetHookd: `/explore?brand_id=13478715&status=active` |
| **Anime Gear Guru** & **Hoshi Clothing** | `517614`<br>`7587929` | **52**<br>**30** | Chuyên sâu `anime embroidered` trên Meta Ads (30 ads & 4 ads khớp trực tiếp từ khóa). | Explore trực tiếp trên web GetHookd: `/explore?brand_id=517614&status=active` · `/explore?brand_id=7587929&status=active` |
| **Shizuka Collective** & **Saint Kaizen** *(từ đợt trước)* | `7213113`<br>`361967` | **126**<br>**562** | Anime/Japanese Folklore (*Kitsune/Foxfire*, *Phoenix*) & Dark Fantasy (*Knight/Soldier*). | • `230440685` ([Tsukiyo Foxfire - Score 95](https://app.gethookd.ai/share/ad/230440685?signature=86a002d55953f6f38abc3359fa753399f7add1dd4af72c3faa3025776fd2a58e))<br>• `205746399` ([Soldier Embroidery - Score 97](https://app.gethookd.ai/share/ad/205746399?signature=80fb427724d9f3be8e5cf4fa68003cf90abe1ed58fb70d2902436090b26d0387)) |

---

## 3. Gợi Ý 3 Cụm Idea Chuyển Đổi Sang Nón Nhanh Nhất (Sẵn Sàng Đẩy Vào `/etsy-cap-embroidery`)

1. **Cụm Anime Subtle / Folklore (bán bền, ít rủi ro report IP nhất):**
   - *Kitsune / Foxfire* (Bosuman `131191873`, Shizuka `230440685`), *Oni Mask*, *Katana + Cherry Blossom*, *Two Cats vs Moon* (Embroplace), *Koi Fish*, *Red Cloud / Subtle Shonen Symbol* (Fudoshin `210635885`).
2. **Cụm Anime Character / Scene (bám trend mạnh — tham khảo Artistic Stitch & Zenin):**
   - Tách bố cục ngang `4:3`–`3:2` tập trung vào **đôi mắt / khung mắt anime** (*Gojo/Sukuna eyes*), **vũ khí / biểu tượng nhân vật** (*Zoro 3 kiếm*, *Luffy scar/hat*, *Sky Bison*, *Berserk sword*), thay vì nhồi cả thân người cao dọc (sẽ bị bết chỉ ở chiều cao `5.0 cm` của nón).
3. **Cụm Embroplace Dark Fantasy / Classic Art / Chill:**
   - *Medieval Knight / Campfire*, *Death on the Pale Horse*, *Cats Playing Poker*, *Cocktail Mini Icons*, *Lofi Airplane & Skyscrapers* — bóc khung vuông, giữ mảng nền thoáng để lên nón **Route 1 (Washed)** hoặc **Route 3 (5-Panel Cream Two-Tone)**.
