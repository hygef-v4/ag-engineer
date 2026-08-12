# 🚀 Antigravity Engineer Suite & Plugin Ecosystem

> A **Supercharged Plugin & Skill Suite (70+ Advanced Skills & Subagents)** built for **Antigravity AI Agent**. Automate architecture planning, coding, debugging, code reviewing, security scanning, UI/UX design, and cross-platform deployment.

---

## 🌟 Core Capabilities

The suite brings a specialized ecosystem of engineering skills categorized by domain:

| Category | Key Skills | Description |
| :--- | :--- | :--- |
| **🛠️ Core Engineering** | `ag-fix`, `ag-cook`, `ag-plan`, `ag-worktree`, `ag-ship`, `ag-vibe` | Architectural planning workflows, intelligent debugging, isolated Git Worktree management, and automated PR shipping. |
| **🔒 Security & Audit** | `ag-security-scan`, `ag-security`, `ag-code-review`, `ag-cti-expert` | OWASP vulnerability scans, hardcoded secrets detection, rigorous code quality audits, and threat intelligence. |
| **🎨 UI/UX & Frontend** | `ag-ui-ux-pro-max`, `ag-frontend-design`, `ag-ui-styling`, `ag-stitch` | Premium UI design following UI/UX Pro Max standards for React, Next.js, Flutter, Tailwind CSS, and shadcn/ui. |
| **📊 Diagramming & Analysis** | `ag-tech-graph`, `ag-excalidraw`, `ag-mermaidjs-v11`, `graphify-windows` | Automated technical SVG/PNG diagrams, live Excalidraw canvases, Mermaid.js v11 charts, and codebase knowledge graphs. |
| **⚡ Backend & DevOps** | `ag-backend-development`, `ag-databases`, `ag-devops`, `ag-deploy` | REST/GraphQL/gRPC APIs, database schema design (PostgreSQL/MongoDB), Docker/K8s, and auto-detection deployment. |
| **🤖 AI & Multimodal** | `ag-ai-multimodal`, `ag-ai-artist`, `ag-google-adk-python`, `ag-mcp-builder` | Vision/Audio/Video analysis, AI image generation, Google ADK AI agents, and Model Context Protocol (MCP) server development. |
| **🎮 3D Web & Shaders** | `threejs-*` (10 skills), `ag-threejs`, `ag-shader` | 3D WebGL experiences with Three.js (Animations, PBR Materials, Post-processing) & GLSL Fragment Shaders. |

---

## 📥 Installation

### Method 1: Automatic PowerShell Installer (Recommended)

Open **PowerShell** and run the local installation script directly inside the repository:

```powershell
.\install.ps1
```

Or run the remote one-liner installation script:

```powershell
powershell -ExecutionPolicy Bypass -Command "iwr -useb https://raw.githubusercontent.com/YOUR_USERNAME/ag-engineer/main/install.ps1 | iex"
```

> **Installation Path:**  
> The script automatically installs plugins and skills into your global Antigravity configuration path:  
> `%USERPROFILE%\.gemini\config\plugins\` & `%USERPROFILE%\.gemini\config\skills\`

---

## ⚡ Execution Modes

Antigravity supports **2 flexible execution modes**:

### 1. Smart Auto-Trigger (Semantic Prompt Detection)
Describe your task in natural language. The AI agent **automatically analyzes your intent** and activates the relevant skill:

* *"Scan my repository for security vulnerabilities and hardcoded secrets"* $\rightarrow$ Triggers `ag-security-scan`
* *"Generate a data flow architecture diagram for this project"* $\rightarrow$ Triggers `ag-tech-graph`
* *"Review my latest commit for bugs and code quality issues"* $\rightarrow$ Triggers `ag-code-review`
* *"Enhance the visual aesthetics and accessibility of this component"* $\rightarrow$ Triggers `ag-ui-ux-pro-max`

### 2. Explicit Trigger (Direct Slash Commands)
You can directly trigger any skill or workflow using `/` commands or `@` mentions:
* `/ag-fix` - Start a systematic root-cause debugging workflow.
* `/ag-plan` - Create a detailed architecture implementation plan before writing code.
* `/ag-deploy` - Ship and deploy the application to your hosting platform.

---

## 📂 Repository Structure

```
ag-engineer/
├── README.md                          # Documentation and user guide
├── install.ps1                        # Automated PowerShell installer for Windows
├── .gitignore                         # Git ignore configuration
├── plugins/
│   └── antigravity-engineer/          # Core plugin suite (70+ Skills, Subagents, Rules)
│       ├── plugin.json
│       ├── AGENTS.md
│       ├── agents/
│       └── skills/
└── skills/                            # Standalone standalone skills
    ├── graphify/
    ├── threejs-animation/
    ├── threejs-fundamentals/
    ├── threejs-geometry/
    └── ...
```

---

## 🤝 Contributing & Creating Custom Skills

To add a new skill to the suite:
1. Place your skill in `skills/<your-skill-name>/`
2. Ensure `SKILL.md` contains valid YAML frontmatter:
   ```yaml
   ---
   name: your-skill-name
   description: "Concise explanation of what the skill does and when to use it..."
   ---
   ```
3. Re-run `.\install.ps1` to load your new skill into Antigravity.

---

*Powered by Antigravity AI Engine & Advanced Agentic Coding.*
