# DoingTools

Free, open-source alternatives to paid tools, all in one place, with one command to get each one running.

Every tool here is someone else's open-source project. DoingTools doesn't copy their code: it keeps a short **recipe** for each one (where it lives, what it needs, how to start it), and the `doing` command downloads, starts and updates the real thing from its official source.

## The tools

<!-- tools:start -->
| Tool | Replaces | Category | How it runs | Start it | Source |
|---|---|---|---|---|---|
| **AppFlowy** | Notion | Docs & notes | desktop app | `./doing run appflowy` | [repo](https://github.com/AppFlowy-IO/AppFlowy) |
| **Cal.diy** | Calendly | Scheduling | self-hosted (Docker) | `./doing run cal-diy` | [repo](https://github.com/calcom/cal.diy) |
| **Cap** | Loom | Screen recording | desktop app + self-hosted web (Docker) | `./doing run cap` | [repo](https://github.com/CapSoftware/Cap) |
| **Dossier** | Teal, Huntr, Jobscan | Job search | self-hosted (Docker) or desktop app | `./doing run dossier` | [repo](https://github.com/AienTech/dossier) |
| **All-In-One Free SEO Tool** | Semrush, Ahrefs, Moz | Marketing & SEO | self-hosted (Docker) or desktop installer | `./doing run free-seo-tool` | [repo](https://github.com/IamRamgarhia/All-In-One-Free-SEO-Tool) |
| **Freefield** | Higgsfield | Image & video AI | self-hosted (Docker + NVIDIA GPU) | `./doing run freefield` | [repo](https://github.com/neuregex/freefield) |
| **OpenProject** | Asana | Project management | self-hosted (Docker) | `./doing run openproject` | [repo](https://github.com/opf/openproject) |
| **OpenWhispr** | Wispr Flow | Voice & audio | desktop app | `./doing run openwhispr` | [repo](https://github.com/openwhispr/openwhispr) |
| **VoiceStudio** | ElevenLabs | Voice & audio | desktop app or self-hosted (Docker) | `./doing run voicestudio` | [repo](https://github.com/debpalash/VoiceStudio) |
<!-- tools:end -->

## Quick start

You need **git** and, for most tools, **Docker** ([Docker Desktop](https://www.docker.com/products/docker-desktop/) on Mac/Windows). On Windows, use WSL or Git Bash.

```bash
git clone https://github.com/seyidev-ops/DoingTools.git
cd DoingTools

./doing list               # see every tool
./doing info openproject   # what it needs, links, first-login details
./doing run openproject    # download (if needed) and start it
./doing stop openproject
./doing update all         # pull the latest version of everything you've downloaded
```

Desktop apps (AppFlowy, OpenWhispr, Cap's recorder, VoiceStudio) are easiest from their download links: `./doing info <tool>` shows them.

### Ports

Every web tool has its own port, so they can all run at once.

| Port | Tool |
|---|---|
| 3000 | Cal.diy |
| 3000+ | Freefield (takes the first free port from 3000 and prints its link) |
| 3010 | Cap |
| 3030 | All-In-One Free SEO Tool |
| 3040 | Dossier |
| 3900 | VoiceStudio |
| 8080 | OpenProject |

### Free means free

Every tool here runs without a subscription, paid API key or per-use fee. The only rule for adding a tool: if it needs a paid service to do its main job, find a free one instead.

Two honest limits:

- **SEO:** nobody gives away exact keyword search volumes or a full backlink index for free. The SEO tool estimates volumes from Google Trends, autocomplete and search results, and gets backlinks from Search Console and Common Crawl. Everything else Semrush does (audits, rank tracking, reports) is fully covered.
- **Freefield** runs AI models on your own computer, so it needs an NVIDIA graphics card (RTX 20 series or newer). Without one you'd have to rent a GPU, which costs money.

## Adding a new tool

```bash
./doing new plane          # copies recipes/_template to recipes/plane
# edit recipes/plane/tool.json and recipes/plane/run.sh
./doing check              # validates recipes and checks the repo is reachable
./doing readme             # refreshes the table above
```

Full guide: [docs/ADDING_A_TOOL.md](docs/ADDING_A_TOOL.md).

## Layout

```
doing                 the command
lib/helpers.sh        helpers recipes can use (need, secret, say, open_url)
recipes/<tool>/       tool.json + run.sh (+ stop.sh, logs.sh)
recipes/_template/    starting point for new tools
tools/                downloaded source (not committed)
state/                generated keys and data per tool (not committed)
```

## Licenses

DoingTools' own scripts are MIT. Each tool keeps its own license (shown by `./doing info <tool>`), and you follow that license when you use or host it. Several are AGPL/GPL, which matters if you change them and offer them to others as a service.
