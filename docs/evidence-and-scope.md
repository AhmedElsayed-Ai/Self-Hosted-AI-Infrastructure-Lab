# Evidence and scope

This case study documents Ahmed Elsayed's personal local AI lab, not development of Ollama, Open WebUI or Qwen.

| Evidence | Supported claim | Limitation |
| --- | --- | --- |
| August 13, 2026 lab conversation | Ollama installed on Kali Linux; prior assistant recorded version 0.12.9 and systemd active (running) | Historical conversation record, not a newly inspected terminal transcript |
| August 13, 2026 lab conversation | ollama run qwen2.5-coder:7b; prior assistant recorded download of approximately 4.7 GB, success and interactive prompt | Model execution reported historically; no raw output or benchmark supplied here |
| August 17, 2026 lab conversation | CPU-only operation and no NVIDIA/AMD GPU detected warning reported; diagnostic checks proposed | GPU availability, driver cause and remediation not established |
| December 2026 user confirmation | Open WebUI installed and connected in the personal lab | Installation method, deployment date, exact configuration, screenshots and end-to-end response not independently verified |
| open-webui-0.11.4.zip | Upstream source archive; package.json identifies 0.11.4; Dockerfile and compose variants included | Source archive does not prove the user's installed version or deployment method |

Archive inspected offline: 5,341 entries including directories; upstream package metadata, README, license and example Compose manifest inspected. No obvious personal database, runtime log or deployment evidence filenames found in the inventory. This is not a complete source-code audit.

The upstream source is not republished. The license in the archive includes conditions on redistribution and branding. All third-party projects retain their respective ownership and licenses. No custom contribution, model training, GPU acceleration, Docker deployment or production security is claimed.

References: [Ollama](https://github.com/ollama/ollama), [Open WebUI](https://github.com/open-webui/open-webui), [Qwen2.5-Coder model](https://ollama.com/library/qwen2.5-coder).
