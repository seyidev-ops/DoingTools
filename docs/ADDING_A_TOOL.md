# Adding a tool

Each tool is one folder in `recipes/`. Adding one takes about five minutes.

**The one rule: it must be free.** If a tool needs a paid API key, subscription or per-use fee to do its main job, pick a different tool that doesn't.

## 1. Create the recipe

```bash
./doing new <id>
```

Use a short lowercase id, like `plane` or `immich`. This copies `recipes/_template/`.

## 2. Fill in `tool.json`

| Field | What to put |
|---|---|
| `name` | Display name |
| `replaces` | The paid product it replaces |
| `category` | Reuse an existing one when it fits (`./doing list` shows them) |
| `repo` | The official GitHub URL. Double-check the owner name |
| `license` | From the repo's LICENSE file |
| `kind` | `desktop app`, `self-hosted (Docker)`, `web app (local)`, or a mix |
| `url` | Where it opens once running, if anything |
| `download` | Installer or releases page, if there is one |
| `needs` | Programs the user must have, e.g. `["git", "docker"]` |
| `clone` | `true` if `run.sh` needs the source code; `false` if it only pulls a Docker image or opens a download page |
| `notes` | First-login details, required API keys, port clashes |

## 3. Write `run.sh`

Copy the start steps from the tool's own README; prefer its official Docker image or compose file. The script runs inside `tools/<id>` (when `clone` is true) or `state/<id>`, with these helpers:

- `need docker node` stops with a clear message if something is missing
- `secret NAME "openssl rand -hex 32"` creates a key once, saves it in `state/<id>.env`, and returns the same value next time
- `say`, `warn`, `die`, `open_url`

Add `stop.sh` and `logs.sh` for anything that keeps running in the background. Make `run.sh` safe to run twice.

Check the port against the table in the README and note any clash in `notes`.

## 4. Check and publish

```bash
./doing check
./doing readme
./doing run <id>    # try it
git add recipes/<id> README.md && git commit -m "Add <name> (<replaces> alternative)"
```
