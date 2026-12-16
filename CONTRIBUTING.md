# Contributing to solution-advisor-quickstart

This is a self-run GitHub QuickStart: a local advisory workflow that
generates evidence-linked architecture briefs. Contributions should
preserve the "no model download, no mandatory GPU, no cluster
requirement" local-first experience.

## Before you open a PR

Run the local validation:

```bash
make test
make test-publication
make chart-check
```

`make test-publication` is the README gate: it checks the required sections,
the Tags block, and that `docs/media/` holds the walkthrough video, its captions
and its poster and that the README still links all three. It needs `pytest`; the
offline suite does not. Both run in CI.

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

## Deliberate deviations from the factory quickstart shape

`tests/publication/` enforces the shared README rules where this repository can
meet them. Where it cannot, the rule is recorded here with its reason instead of
being skipped, so that a later reader can tell a decision from an oversight.
Neither entry below is decided: both change the product presentation rather than
the README, so they are the maintainer's call, and the gate stays silent on them
until that call is made.

| Deviation | Reason | Status |
|---|---|---|
| The H1 does not open with an action verb — it is the product name, `Red Hat x Intel Solution Architect Advisor` (42 characters, within the 64-character limit) | The catalog entry and the learner guide both refer to this quickstart by its product name. Rewriting the heading to lead with a verb renames the product to satisfy a formatting rule. | Outstanding — maintainer decision |
| The opening paragraph is 392 characters, against a 160-character short-description limit | That paragraph carries the audience statement (*solution architects, specialists and technical sellers*) and the local-only constraint, both of which the learner guide depends on. Cutting it to 160 characters moves that content somewhere else rather than removing it. | Outstanding — maintainer decision |

The table is not yet the whole picture, and it is worth saying so rather than
letting two rows imply conformance. The factory shape around the tests is also
absent here: the suite is one flat directory under
`services/solution-agent/tests` rather than `test-contracts` / `test-unit` /
`test-integration` / `test-benchmarks`, there is no `test-all` target, no
`audit-claims` gate and no `lint` target. None of those has been adjudicated
yet, so none of them is listed above with a status — they are open, not decided.

## Reporting issues

Include the model name, the query, and the `inference_log` section
from the response. Do not include customer data.
