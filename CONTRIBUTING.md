# Contributing to solution-advisor-quickstart

This is a self-run GitHub QuickStart: a local advisory workflow that
generates evidence-linked architecture briefs. Contributions should
preserve the "no model download, no mandatory GPU, no cluster
requirement" local-first experience.

## Before you open a PR

Run the local validation:

```bash
make test
make chart-check
```

## What lives where

| Directory | What |
|---|---|
| `services/solution-agent/` | The FastAPI agent (advisory endpoint) |
| `services/solution-tools/` | MCP catalog server (hardware, platform, pattern) |
| `services/solution-ui/` | Nginx browser UI |
| `scripts/` | Local launcher, UI proxy, validation scripts |
| `chart/` | Optional OpenShift deployment (Helm) |
| `docs/` | Learner journey, customization, review, validation evidence |

## Adding a catalog entry

1. Edit `services/solution-tools/catalog/` (JSON, not a database).
2. Include an `id`, `name`, `description`, and at least one `use_case`.
3. Verify the entry appears: `curl localhost:8095/tools | python3 -m json.tool`

## Changing the advisory prompt

The prompt is in `chart/values.yaml` under `prompt:`. Keep it grounded:
the agent must cite catalog record IDs and state unknowns explicitly.

## Reporting issues

Include the model name, the query, and the `inference_log` section
from the response. Do not include customer data.
