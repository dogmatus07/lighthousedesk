# LighthouseDesk

LighthouseDesk is an internal customer support platform built by Lynkevo.

It is designed to progressively replace third-party support SaaS tools (Zendesk, Freshdesk, etc.) with a fully controlled, self-hosted, and automation-driven system.

---

## 🎯 Vision

LighthouseDesk is not just a support tool.

It is a **central operational system for e-commerce customer support**, combining:
- multi-channel communication
- automation workflows
- data-driven reporting
- AI-assisted agents

---

## 🚧 Current Status

Internal project (not public, not commercialized).

Primary goals:
- reduce SaaS costs
- centralize operations
- improve efficiency
- build long-term internal asset

---

## ⚙️ Stack

- Chatwoot (self-hosted)
- DigitalOcean (infrastructure)
- Docker / Docker Compose
- Nginx (reverse proxy)
- PostgreSQL / Redis
- n8n (automation engine)
- OpenAI (AI assistant layer)
- Shopify API (data source)

---

## 🧱 Architecture

- `app.lighthousedesk.com` → Chatwoot app
- `lighthousedesk.com` → landing (future)
- n8n → automation workflows
- external APIs → Shopify, tracking services

---

## 🗺️ Roadmap

1. Deploy Chatwoot (self-hosted)
2. Brand as LighthouseDesk
3. Pilot on 1 store
4. Expand to multiple stores
5. Add automation (n8n)
6. Build custom reporting layer
7. Add AI assistant for agents

---

## 📦 Repository Structure
lighthousedesk/
├── docs/
├── infra/
├── app/
└── README.md


---

## 🧠 Philosophy

- Start simple
- Use real data
- Avoid over-engineering
- Build incrementally
- Focus on operations first, features later

---

## 👨‍💻 Maintained by

Lynkevo