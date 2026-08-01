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
| `roster/` | Real inventory — devices, interfaces, cables, IPAM, circuits. Structured according to the schema in [`cprima-homelab/soho-infra-model`](https://github.com/cprima-homelab/soho-infra-model) (same relative file layout: `device_roles.yaml`, `physical/`, `circuits/`, `ipam/`). |
| `pillar/` | Desired state — Salt pillar data (VLANs, firewall rules, DNS records, hostnames) that Salt applies to your devices. |
| `evidence/` | Raw collector output with provenance metadata (source, timestamp, device slug). Unlike `soho-infra-model` (which must hold zero instance data since it's the public machinery repo), evidence **is** meant to be committed here — this is the private repo, this is where real data belongs. |

## Validating roster/ against the schema

`soho-infra-model` owns the schema (`schema/`, `data/_enums.yaml`) and the
validator (`tools/preview.py`). This template doesn't vendor a copy —
point the validator at your fork's `roster/` instead of its own `data/`:

```bash
# from a checkout of cprima-homelab/soho-infra-model, alongside your fork
uv run tools/preview.py --model ../your-fork/roster --schema schema
```

(`--model`/`--schema` CLI flags are not wired up yet as of this template's
current state — `tools/preview.py` in `soho-infra-model` still hardcodes
its own `data/`/`schema/` paths. Cross-repo validation is a known gap,
deferred rather than solved with a premature abstraction.)
