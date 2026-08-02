# homelab-iac-template

Fork-from template for cprima-homelab's "bring your own data, use our
machinery" pattern. This repo has **no instance data** — it's the empty
shape a real household's data fills in.

## Entry point

1. Use this repo as a GitHub template ("Use this template" or `gh repo
   create <your-repo> --private --template cprima-homelab/homelab-iac-template`)
   to create your own **private** repo.
2. Clone [`cprima-homelab/control-plane`](https://github.com/cprima-homelab/control-plane)
   and `docker compose up` — the Salt master starts and mounts your fork's
   states via gitfs.
3. Run collectors (see
   [`cprima-homelab/saltext-openwrt-ubus`](https://github.com/cprima-homelab/saltext-openwrt-ubus),
   [`cprima-homelab/netgear-switch-inventory`](https://github.com/cprima-homelab/netgear-switch-inventory),
   [`cprima-homelab/dns-monitor`](https://github.com/cprima-homelab/dns-monitor))
   against your network. Evidence lands in `evidence/`, gets reconciled into
   `roster/`.

## Layout

| Directory | Contents |
|---|---|
| `bootstrap/` | First-boot config templates per device type (DietPi, etc.). Copy `.env.example` to `.env`, run `just render-bootstrap`, copy `output/` to the SD card. |
| `roster/` | Real inventory — devices, interfaces, cables, IPAM, circuits. Structured according to the schema in [`cprima-homelab/infra-schema`](https://github.com/cprima-homelab/infra-schema) (same relative file layout: `device_roles.yaml`, `physical/`, `circuits/`, `ipam/`). |
| `states/` | Salt state files. Mounted by `control-plane` via gitfs. `top.sls` maps minion IDs to state trees. |
| `pillar/` | Desired state — Salt pillar data (VLANs, firewall rules, DNS records, hostnames) that Salt applies to your devices. |
| `evidence/` | Raw collector output with provenance metadata (source, timestamp, device slug). Unlike `infra-schema` (which must hold zero instance data since it's the public machinery repo), evidence **is** meant to be committed here — this is the private repo, this is where real data belongs. |

## Bootstrap a new node (DietPi example)

```bash
cd bootstrap/dietpi
cp .env.example .env          # fill in hostname, SSH key, Salt master IP, …
just render-bootstrap         # writes output/ (gitignored)
# copy output/* to the boot partition of the DietPi SD card
```

## Validating roster/ against the schema

`infra-schema` owns the schema (`schema/`, `data/_enums.yaml`) and the
validator (`tools/preview.py`). This template doesn't vendor a copy —
point the validator at your fork's `roster/` instead of its own `data/`:

```bash
just validate-roster          # requires infra-schema checked out alongside this repo
# or directly:
uv run tools/preview.py --model ../your-fork/roster
```

(`--schema` defaults to `infra-schema`'s own `schema/`, and enums always
resolve from `infra-schema`'s `data/_enums.yaml` regardless of `--model`
— your fork's `roster/` never needs its own copy of either.)
