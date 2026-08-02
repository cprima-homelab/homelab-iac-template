# states/

Salt state files for this homelab instance. The Salt master (see
`cprima-homelab/control-plane`) mounts this directory via gitfs.

`top.sls` maps minion IDs to state trees. Empty by default — add
states alongside pillar data as your infrastructure grows.
