set shell := ["bash", "-c"]

# Render DietPi bootstrap files for a node.
# Reads bootstrap/dietpi/.env (copy from .env.example and fill in).
# Output lands in bootstrap/dietpi/output/ — copy to SD card boot partition.
render-bootstrap node="dietpi":
    bash bootstrap/{{node}}/render.sh

# Validate roster/ against infra-schema.
# Requires a checkout of cprima-homelab/infra-schema alongside this repo.
validate-roster schema="../infra-schema":
    uv run --project {{schema}} {{schema}}/tools/preview.py --model roster/
