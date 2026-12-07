# Cài Đặt Nhanh GetHookd MCP Trên Máy Mới (Google Antigravity)

> [!IMPORTANT]
> **Bảo mật API Key:** Theo quy định bảo mật chính thức của GetHookd, **API key (`gh_...`) tuyệt đối không được lưu vào Git repository**. Khi sang máy mới, bạn chỉ cần gắn key vào file cấu hình cục bộ (đã được `.gitignore` bảo vệ) theo 1 trong 2 cách dưới đây.

---

## Cách 1: Cấu hình Global cho toàn bộ máy mới (Khuyên dùng)

Mở (hoặc tạo mới) file cấu hình MCP toàn cục của Antigravity tại:
- **Windows:** `C:\Users\<Tên_User>\.gemini\config\mcp_config.json`
- **macOS / Linux:** `~/.gemini/config/mcp_config.json`

Gộp khối `"gethookd"` vào trong `"mcpServers"` (giữ nguyên các MCP server khác như `tobyflow` nếu có):

```json
{
  "mcpServers": {
    "gethookd": {
      "serverUrl": "https://app.gethookd.ai/api/mcp/v1",
      "url": "https://app.gethookd.ai/api/mcp/v1",
      "headers": {
        "Authorization": "Bearer <DÁN_GETHOOKD_API_KEY_CỦA_BẠN_VÀO_ĐÂY>"
      }
    }
  }
}
```

## Cách 2: Cấu hình riêng cho Workspace `erp-manage-ecom`

Copy file mẫu `workflows/gethookd-cap-research/mcp_config.example.json` thành `.agents/mcp_config.json` ngay tại thư mục gốc của repo, sau đó điền key `gh_...` của bạn vào. File `.agents/mcp_config.json` đã được đưa vào `.gitignore` nên sẽ **không bao giờ bị push nhầm lên GitHub**.

---

## Lấy lại hoặc tạo API Key ở đâu?
- Nếu bạn còn giữ key `gh_...` từ máy cũ: copy trực tiếp từ `C:\Users\TD STORE\.gemini\config\mcp_config.json`.
- Hoặc truy cập trang quản lý API & MCP của GetHookd để tạo key mới trong 5 giây:
  https://app.gethookd.ai/integrations/api-mcp

---

## Kiểm tra kết nối & Sử dụng kết hợp `/etsy-cap-embroidery`
1. Mở repo `erp-manage-ecom` trong **Google Antigravity** (2 skill `/gethookd`, `/etsy-cap-embroidery` và `/etsy-eye-tracking` trong `.agents/skills/` sẽ tự động kích hoạt).
2. Vào **Customizations ➔ MCP Servers** (hoặc gõ `/mcp` trên CLI) để xác nhận `gethookd` đã sáng đèn xanh.
3. Mở file báo cáo đối thủ [`cap_embroidery_brand_research.md`](./cap_embroidery_brand_research.md) và bảo Antigravity:
   - *"Dùng GetHookd xem ảnh mẫu ad của Derschutze / Disturbia / Shizuka Collective qua `get_ad_media` rồi lên bộ prompt TobyFlow 4 bước `/etsy-cap-embroidery` cho mình."*
