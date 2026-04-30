# ERPNext Local Dev Notes

- Runtime stack path: `/data/projects/!research/crm-platforms/erpnext`
- Forked app source: `/data/projects/erpnext/erpnext`
- GitHub fork: `https://github.com/ctmakc/erpnext`

## Current Local Workflow

- Start dev stack:
  - `./start-erpnext-dev.sh`
- Main URL:
  - `http://127.0.0.1:8080`
- Login:
  - `Administrator / ${ERPNEXT_ADMIN_PASSWORD:-<local demo password>}`

## How This Is Wired

- Base runtime comes from `pwd.yml` in the local `frappe_docker` checkout.
- Dev override comes from `pwd.dev.override.yml`.
- The override bind-mounts `/data/projects/erpnext/erpnext` into:
  - `/home/frappe/frappe-bench/apps/erpnext`
- This means Python-side ERPNext code changes in the fork become visible to the containers immediately after service restart or app reload.

## Known Limits

- This is still the disposable demo topology from `frappe_docker`, adapted for local app development.
- Frontend may briefly return `502` right after container recreate while backend gunicorn is still booting.
- Asset pipeline and deeper app-dev workflow are not fully formalized yet; this setup is the current fast iteration base.
