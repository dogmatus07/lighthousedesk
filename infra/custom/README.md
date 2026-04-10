# LighthouseDesk — Custom Branding Assets

Place your branding files in this directory.

## Required Files

| File | Description | Recommended Size |
|------|-------------|-----------------|
| `logo.png` | Main logo (light backgrounds) | 200×50px |
| `logo-dark.png` | Logo for dark backgrounds | 200×50px |
| `favicon.png` | Browser tab icon | 32×32px |
| `custom.css` | CSS branding overrides | — |

## Applying the CSS

Two ways to inject `custom.css`:

### Option 1 — Chatwoot UI (Easiest)
1. Go to **Settings → Account → Custom CSS**
2. Paste the contents of `custom.css`
3. Save — applied instantly, no restart needed

### Option 2 — Nginx served file
The `docker-compose.yml` mounts `custom.css` to `/app/public/custom.css`.
Nginx serves it at `https://app.lighthousedesk.com/custom.css`.
Chatwoot must be configured to load it (not built-in — requires Chatwoot's Custom CSS setting).

**Recommended: Option 1** — it survives image upgrades automatically.

## Logo Replacement

The `docker-compose.yml` mounts logo files into the container.
Chatwoot reads logos from `/app/public/brand-assets/`.

After placing files here, run:
```bash
docker compose restart rails
```
