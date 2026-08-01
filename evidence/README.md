# evidence/

Raw collector output, one directory per device slug, one timestamped
subdirectory per collection run:

```
evidence/<device-slug>/<ISO-8601-timestamp>/configured__<package>.json
evidence/<device-slug>/<ISO-8601-timestamp>/runtime__<domain>.json
```

Each file carries its own provenance (source, collector, timestamp) —
see `saltext-openwrt-ubus`'s `config_evidence()`/`runtime_evidence()`
schema for the exact envelope shape.

**This directory is meant to be committed here.** That's the whole
point of this being a private fork rather than the public
`soho-infra-model` repo — real evidence belongs in your own private
history, not in shared machinery. `soho-infra-model` gitignores an
`evidence/` directory entirely for exactly this reason; this template
does not.

Collector output already passes through the sensitivity classification
in `saltext-openwrt-ubus` before it's written (secrets like WireGuard
`private_key` are redacted to `null` at collection time) — but treat
that as defense in depth, not a reason to relax who can read this repo.
