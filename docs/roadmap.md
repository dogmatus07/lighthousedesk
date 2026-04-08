# LighthouseDesk Roadmap

## Phase 1 — Infrastructure

Goal: get a working system online

- Deploy DigitalOcean droplet
- Install Docker & Docker Compose
- Deploy Chatwoot
- Configure domain: app.lighthousedesk.com
- Setup SSL (Let's Encrypt)
- Setup backups

---

## Phase 2 — Branding

Goal: remove Chatwoot identity

- Rename to LighthouseDesk
- Replace logo
- Update favicon
- Customize login page
- Update UI wording

---

## Phase 3 — Pilot (1 Store)

Goal: validate real usage

- Create inbox (e.g. Pridola UK)
- Add agents
- Setup tags
- Setup macros
- Define workflows
- Handle real tickets

Duration: 2–4 weeks

---

## Phase 4 — Multi-Store

Goal: scale structure

- Add second store
- Separate inboxes
- Define team structure
- Improve assignment rules
- Validate scalability

---

## Phase 5 — Automation

Goal: increase efficiency

- Connect n8n
- Shopify order lookup
- Tracking automation
- Response prefill
- Slack/Telegram notifications

---

## Phase 6 — Reporting

Goal: replace manual reporting

- Extract data from Chatwoot
- Store in Google Sheets / DB
- Generate weekly reports
- Slack summary automation
- HTML/PDF reports

---

## Phase 7 — AI Layer

Goal: augment agents

- AI response suggestions
- ticket summarization
- classification assistance
- internal copilots

---

## Guiding Rule

Each phase must:
- be tested in production
- solve real problems
- remain simple