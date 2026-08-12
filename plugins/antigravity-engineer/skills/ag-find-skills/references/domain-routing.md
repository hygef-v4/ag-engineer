# ClaudeKit Domain Routing

Use this file only when choosing between installed ClaudeKit skills. If the user
asks to discover or install external skills, return to `../SKILL.md` and use the
Skills CLI flow.

## Routing Rules

- If the user names a skill, use that skill.
- Pick one primary skill per distinct intent. Mention secondary skills only as
  follow-up helpers.
- If the task needs a multi-step sequence, read
  `../../cook/references/workflow-routing.md` after choosing the primary skill.
- If two skills overlap, prefer the more specific domain skill over a generic
  workflow skill.

## Frontend and UI

| User intent | Primary skill |
|---|---|
| Replicate a mockup, screenshot, or video | `/ag-frontend-design` |
| Build React or TypeScript components | `/ag-frontend-development` |
| Style with Tailwind or shadcn/ui | `/ag-ui-styling` |
| Choose color, typography, layout, or design system | `/ag-ui-ux-pro-max` |
| Audit UI accessibility or UX | `/ag-web-design-guidelines` |
| Apply React or Next.js performance patterns | `/ag-react-best-practices` |
| Generate UI designs with Stitch | `/ag-stitch` |
| Build 3D, WebGL, or Three.js scenes | `/ag-threejs` |
| write_to_file shaders or procedural graphics | `/ag-shader` |

## Codebase Understanding

| User intent | Primary skill |
|---|---|
| Locate files or understand code quickly | `/ag-scout` |
| Pack a repository for LLM use | `/ag-repomix` |
| Semantic go-to-definition or find-usages | `/ag-gkg` |
| Build a queryable knowledge graph | `/ag-graphify` |

## Backend, Data, and Auth

| User intent | Primary skill |
|---|---|
| Build REST, GraphQL, or backend services | `/ag-backend-development` |
| Add auth, OAuth, sessions, or passkeys | `/ag-better-auth` |
| Design schemas or write SQL/NoSQL queries | `/ag-databases` |
| Integrate Stripe, Polar, Paddle, or SePay | `/ag-payment-integration` |

## Infrastructure and Security

| User intent | Primary skill |
|---|---|
| Deploy to hosted platforms | `/ag-deploy` |
| Docker, Kubernetes, CI/CD, or cloud ops | `/ag-devops` |
| STRIDE/OWASP audit with remediation | `/ag-security` |
| Secret, dependency, or vulnerability scan | `/ag-security-scan` |
| OSINT or cyber threat intelligence | `/ag-cti-expert` |

## AI, MCP, and Browser Automation

| User intent | Primary skill |
|---|---|
| Context, memory, or agent architecture | `/ag-context-engineering` |
| Generate `llms.txt` | `/ag-llms` |
| Build Google ADK agents | `/ag-google-adk-python` |
| Build MCP servers | `/ag-mcp-builder` |
| Convert code into CLI/MCP surface | `/ag-agentize` |
| Discover or execute MCP tools | `/ag-use-mcp` |
| Test generic browser workflows | `/ag-agent-browser` |
| Use the user's real Chrome profile | `/ag-chrome-profile` |

## Testing, Docs, and Media

| User intent | Primary skill |
|---|---|
| Run tests, coverage, or TDD gates | `/ag-test` |
| Playwright, Vitest, k6, visual or a11y tests | `/ag-web-testing` |
| Project docs init/update/summarize | `/ag-docs` |
| Library/framework docs lookup | `/ag-docs-seeker` |
| Visual explanation, preview, slides, or diagrams | `/ag-preview` |
| Mermaid syntax | `/ag-mermaidjs-v11` |
| Publish-grade technical diagrams | `/ag-tech-graph` |
| Video/audio/image processing | `/ag-media-processing` |
| HTML-template video rendering | `/ag-html-video` |

## Frameworks and Platforms

| User intent | Primary skill |
|---|---|
| Next.js, App Router, RSC, Turborepo | `/ag-web-frameworks` |
| TanStack Start/Form/AI | `/ag-tanstack` |
| React Native, Flutter, SwiftUI, Kotlin | `/ag-mobile-development` |
| Shopify apps, extensions, or themes | `/ag-shopify` |
