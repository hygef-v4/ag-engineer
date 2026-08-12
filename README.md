# 🚀 Antigravity Engineer Suite & Plugin Ecosystem

> Bộ **Plugin & Skill Suite nâng cao (70+ Supercharged Skills & Subagents)** dành cho **Antigravity AI Agent**. Tự động hóa từ quy trình Lập kế hoạch, Code, Debug, Review, Security Scan, UI/UX Design cho đến Deploy ứng dụng.

---

## 🌟 Chức năng Nổi bật (Core Capabilities)

Bộ Plugin mang đến hệ sinh thái kỹ năng chuyên sâu được chia theo từng nhóm lĩnh vực kỹ thuật:

| Phân loại | Kỹ năng tiêu biểu (Skills) | Mô tả công dụng |
| :--- | :--- | :--- |
| **🛠️ Core Engineering** | `ag-fix`, `ag-cook`, `ag-plan`, `ag-worktree`, `ag-ship`, `ag-vibe` | Quy trình Lập kế hoạch kiến trúc, Fix lỗi thông minh, quản lý Git Worktree cách ly và Ship PR tự động. |
| **🔒 Security & Audit** | `ag-security-scan`, `ag-security`, `ag-code-review`, `ag-cti-expert` | Quét lỗ hổng OWASP, lộ hardcoded secrets, rà soát code quality và phân tích an ninh mạng. |
| **🎨 UI/UX & Frontend** | `ag-ui-ux-pro-max`, `ag-frontend-design`, `ag-ui-styling`, `ag-stitch` | Thiết kế giao diện đỉnh cao theo chuẩn UI/UX Pro Max, hỗ trợ React, Next.js, Flutter, Tailwind, shadcn/ui. |
| **📊 Diagramming & Analysis** | `ag-tech-graph`, `ag-excalidraw`, `ag-mermaidjs-v11`, `graphify-windows` | Tự động tạo sơ đồ kiến trúc SVG/PNG, vẽ Excalidraw, Mermaid.js v11 và xây dựng Knowledge Graph cho codebase. |
| **⚡ Backend & DevOps** | `ag-backend-development`, `ag-databases`, `ag-devops`, `ag-deploy` | Xây dựng REST/GraphQL APIs, thiết kế DB (PostgreSQL/MongoDB), Docker/K8s và tự động Deploy đa nền tảng. |
| **🤖 AI & Multimodal** | `ag-ai-multimodal`, `ag-ai-artist`, `ag-google-adk-python`, `ag-mcp-builder` | Phân tích Vision/Audio/Video, tạo ảnh AI, xây dựng AI Agent chuẩn Google ADK và phát triển MCP Server. |
| **🎮 3D Web & Shaders** | `threejs-*` (10 skills), `ag-threejs`, `ag-shader` | Xây dựng trải nghiệm 3D WebGL với Three.js (Animation, PBR Materials, Post-processing) & GLSL Shaders. |

---

## 📥 Hướng dẫn Cài đặt (Installation)

### Cách 1: Chạy Script PowerShell cài đặt tự động (Khuyên dùng)

Mở **PowerShell** và chạy lệnh cài đặt trực tiếp từ thư mục dự án:

```powershell
.\install.ps1
```

Hoặc chạy lệnh 1-liner từ xa (One-Liner Installation):

```powershell
powershell -ExecutionPolicy Bypass -Command "iwr -useb https://raw.githubusercontent.com/YOUR_USERNAME/ag-engineer/main/install.ps1 | iex"
```

> **Cấu trúc sau khi cài đặt:**
> Script sẽ tự động sao chép các Plugin & Skill vào thư mục toàn cục của Antigravity tại:
> `%USERPROFILE%\.gemini\config\plugins\` & `%USERPROFILE%\.gemini\config\skills\`

---

## ⚡ Cơ chế Sử dụng (How to Use)

Antigravity hỗ trợ **2 cơ chế thực thi linh hoạt**:

### 1. Smart Auto-Trigger (Tự động nhận diện qua Prompt)
Bạn chỉ cần giao tiếp bằng tiếng Việt hoặc tiếng Anh thông thường. AI sẽ **tự động phân tích ý định** và gọi đúng Skill tương ứng:

* *"Quét bảo mật toàn bộ repo xem có bị lộ secret không"* $\rightarrow$ Tự kích hoạt `ag-security-scan`
* *"Tự động vẽ sơ đồ kiến trúc dữ liệu cho dự án"* $\rightarrow$ Tự kích hoạt `ag-tech-graph`
* *"Review giúp tôi commit vừa tạo"* $\rightarrow$ Tự kích hoạt `ag-code-review`
* *"Sửa giúp tôi giao diện màn hình này cho đẹp hơn"* $\rightarrow$ Tự kích hoạt `ag-ui-ux-pro-max`

### 2. Explicit Trigger (Kích hoạt chủ động)
Bạn có thể gõ trực tiếp tên lệnh `/` hoặc đề cập skill trong ô chat:
* `/ag-fix` - Khởi chạy quy trình debug & sửa lỗi có hệ thống.
* `/ag-plan` - Khởi tạo bản thiết kế kiến trúc chi tiết trước khi code.
* `/ag-deploy` - Đẩy ứng dụng lên server/cloud hosting.

---

## 📂 Cấu trúc Repository

```
ag-engineer/
├── README.md                          # Tài liệu hướng dẫn & giới thiệu
├── install.ps1                        # Script tự động cài đặt cho Windows (PowerShell)
├── .gitignore                         # Config bỏ qua file rác OS & logs
├── plugins/
│   └── antigravity-engineer/          # Bộ Plugin chính (70+ Skills, Subagents, Rules)
│       ├── plugin.json
│       ├── AGENTS.md
│       ├── agents/
│       └── skills/
└── skills/                            # Các Standalone Skills độc lập
    ├── graphify/
    ├── threejs-animation/
    ├── threejs-fundamentals/
    ├── threejs-geometry/
    └── ...
```

---

## 🤝 Đóng góp & Phát triển

Nếu bạn muốn tạo thêm skill mới cho Antigravity:
1. Đặt skill trong thư mục `skills/<tên-skill>/`
2. Đảm bảo file `SKILL.md` có đầy đủ thông tin frontmatter:
   ```yaml
   ---
   name: tên-skill-của-bạn
   description: "Mô tả ngắn gọn công dụng và khi nào AI nên dùng..."
   ---
   ```
3. Chạy lại `.\install.ps1` để nạp skill mới vào Antigravity.

---

*Powered by Antigravity AI Engine & Advanced Agentic Coding.*
