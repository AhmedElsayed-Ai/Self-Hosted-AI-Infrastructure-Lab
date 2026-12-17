# Self-Hosted AI Infrastructure | Ollama & Open WebUI

**Ahmed Elsayed · Personal Linux application deployment and support lab**

[Ahmed Elsayed — Personal Website & Technical Portfolio](https://ahmedelsayed-ai.github.io/AhmedElsayed-Ai/)

A local large language model (LLM) infrastructure case study focused on deploying a model-serving backend, managing a Linux service, integrating a browser-based application and diagnosing inference resource allocation.

## Project overview

| Linux platform | Model backend | Model tested historically | UI integration |
| --- | --- | --- | --- |
| Kali Linux | Ollama / systemd | Qwen2.5-Coder 7B | Open WebUI (user-confirmed connection) |

**Technologies:** Linux · systemd · Ollama · Open WebUI · Local LLMs · HTTP API · Bash · Service troubleshooting · Resource monitoring

## Architecture

![Logical local AI architecture](assets/architecture.svg)

The logical design separates the browser interface, application layer, model-serving backend and model. The exact Open WebUI runtime, installed version and backend endpoint have not been independently verified. The diagram describes the intended service relationship rather than a verified physical topology.

## Phase 1 — Linux service deployment

The August 13, 2026 lab discussion records installing Ollama on Kali Linux. The historical assistant summary recorded Ollama 0.12.9 and an active systemd service. The original terminal transcript is not available in this repository.

Service administration and diagnostic reference:

```sh
systemctl status ollama --no-pager
journalctl -u ollama -n 50 --no-pager
ollama list
```

These are reference checks; their current output is not claimed.

## Phase 2 — Local model execution

Historical model command:

```sh
ollama run qwen2.5-coder:7b
```

The August discussion records a download of approximately 4.7 GB, a success message and an interactive prompt. This supports historical model loading/interactive use as reported, not a measured performance result. No benchmark, raw terminal log or output-quality evaluation is included.

## Phase 3 — Open WebUI integration

Installation and connection of Open WebUI were confirmed by Ahmed in December 2026. The supplied Open WebUI 0.11.4 ZIP is an upstream source archive, not an installation log. Its package metadata, README, license and Compose example were inspected offline. The archive includes Docker-related files, but their presence does not establish that Docker was used for this lab.

The actual deployment method and installed UI version remain unconfirmed. An end-to-end model response through the UI has not been independently evidenced.

[Deployment reference and historical context](docs/reference-deployment.md)

## Phase 4 — CPU/GPU troubleshooting

The August 17 lab discussion reported CPU-only operation and a warning that no NVIDIA/AMD GPU was detected.

| Diagnostic step | Purpose |
| --- | --- |
| Inspect PCI device visibility | Establish what hardware the Linux environment can see |
| Check relevant vendor utility | Investigate driver/device accessibility |
| Review Ollama service logs | Identify backend detection warnings |
| Inspect ollama ps with a loaded model | Check processor allocation |
| Review virtualization if applicable | Determine whether compute hardware is exposed to the guest |

No root cause, driver repair or successful GPU acceleration is established. CPU execution is a valid fallback for compatible workloads; it should not be represented as a GPU-enabled deployment.

## Phase 5 — Application support and troubleshooting

| Scenario | Diagnostic focus |
| --- | --- |
| Backend unavailable | systemd, journal, listener and HTTP API |
| Model unavailable | Model inventory, storage, RAM and exact tag |
| UI cannot reach model backend | Runtime network namespace, backend URL and application logs |
| CPU-only inference | Device visibility, drivers, service logs and processor allocation |
| Slow generation | Resource utilization and repeatable performance measurements |
| Data loss or unauthorized access | Persistence, backups, authentication and network exposure |

The CPU-only warning is a reported historical issue. Other scenarios are proposed troubleshooting procedures, not previously resolved incidents.

[Full troubleshooting runbook](docs/troubleshooting-runbook.md)

## Diagnostic reference

```sh
bash scripts/inspect-local-ai.sh
```

The Bash helper is newly assembled for this portfolio. It queries local service status, model inventory, the loopback API, hardware visibility, memory, disk and listening sockets. It does not install software or change configuration. It has not been tested against the actual lab environment. Review all output before sharing.

## Evidence and limitations

- [Evidence inventory and attribution](docs/evidence-and-scope.md)
- [Deployment reference](docs/reference-deployment.md)
- [Troubleshooting runbook](docs/troubleshooting-runbook.md)
- [Read-only diagnostic helper](scripts/inspect-local-ai.sh)
- [Logical architecture](assets/architecture.svg)

The original Open WebUI source archive is not republished. No authorship of upstream software, custom model training, Docker deployment, GPU acceleration, performance gain or production readiness is claimed. A sanitized screenshot, actual installation method and fresh end-to-end verification would strengthen the evidence.

## Upstream projects

- [Ollama](https://github.com/ollama/ollama)
- [Open WebUI](https://github.com/open-webui/open-webui)
- [Qwen2.5-Coder](https://ollama.com/library/qwen2.5-coder)

This repository documents infrastructure integration and troubleshooting, not original development of the upstream applications.

## Languages, tools and evidence status

**Languages and file formats:** Bash, HTTP API, systemd, SVG, Markdown.

Upstream Open WebUI source archive was reviewed, not republished. Historical Ollama execution and user-confirmed UI connection are distinguished from missing screenshots, installation method and current runtime checks. The Bash helper is a new diagnostic reference; no GPU remediation or production security is claimed.
