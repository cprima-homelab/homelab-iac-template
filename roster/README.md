# roster/

Real inventory data for your network — devices, interfaces, cables,
IP addresses, circuits, tunnels. Empty in this template; a real fork
populates it.

Layout mirrors `cprima-homelab/soho-infra-model`'s `data/` directory
1:1, so its schema (`schema/`) and validator (`tools/preview.py`) apply
directly to this directory once pointed at it:

```
roster/
  device_roles.yaml
  physical/
    sites.yaml
    locations.yaml
    devices.yaml
    interfaces.yaml
    cables.yaml
  circuits/
    providers.yaml
    provider_accounts.yaml
    provider_networks.yaml
    circuits.yaml
    tunnels.yaml
  ipam/
    prefixes.yaml
    ip_addresses.yaml
    vlans.yaml
```

`soho-infra-model/data/_enums.yaml` (the shared vocabulary — enum value
lists) stays in `soho-infra-model`, not here — it's part of the generic
schema, not instance data.
