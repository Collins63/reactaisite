# Decisions

Newest last. Written by AI agents and people through the aiw tools.

## Keep the current AI-focused pricing copy as-is

- **Why:** The existing pricing descriptions already align with the handoff brief to position the service around AI chatbot features, so reworking them would duplicate a completed change.
- **By:** copilot, 2026-10-14

## Remove demo translate-y-20 and give the fixed dock wrapper an explicit mobile width

- **Why:** translate-y-20 pushed the toggle button off-screen on phones (bottom-10 = 40px, shifted 80px); the shrink-wrapped fixed wrapper also gave the popup row no usable width.
- **By:** claude-code, 2026-10-14

## Deploy via multi-stage Docker image: node:22-alpine build, nginx:alpine serving dist on $PORT (default 8080) with SPA fallback

- **Why:** Static Vite build needs no Node at runtime; app uses BrowserRouter so deep links need index.html fallback; most hosts inject $PORT.
- **Alternatives considered:** Serve with `vite preview` or `serve` in a Node image (heavier, not meant for production)
- **By:** claude-code, 2026-12-14
