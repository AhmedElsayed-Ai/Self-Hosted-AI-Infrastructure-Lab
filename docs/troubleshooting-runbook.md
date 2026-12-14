# Local AI service troubleshooting

The CPU-only warning is a historically reported issue. Other scenarios below are proposed diagnostic procedures, not resolved incidents. Use only on an authorized lab host.

## 1. Ollama service fails or is unreachable
Inspect service status and recent journal messages. Check whether a process is listening on the expected interface and port. Query the local model inventory API. Distinguish a failed service from an incorrect address or network path. Do not expose the API publicly as a workaround.

## 2. Model missing or fails to load
Check ollama list and the exact model tag. Review free disk space, RAM, model download integrity and service logs. Test a small prompt locally. A downloaded model and a successfully generated response are separate validation points.

## 3. Open WebUI cannot connect to Ollama
Confirm the actual deployment method first. A loopback URL inside a container refers to that container, not automatically the host. If containerized, inspect the container network and verify the API from the actual UI runtime. If native, verify the backend URL and local listener. Check authentication and application logs without publishing secrets. Confirm model list and a benign prompt through the UI. No specific deployment topology is confirmed in the original record.

## 4. CPU-only inference — observed historical issue
The August conversation reported a warning that no NVIDIA/AMD GPU was detected. Inspect PCI device visibility and, where relevant, the installed GPU vendor utilities. Check service logs for backend detection, then inspect ollama ps while a model is loaded. If Kali is virtualized, determine whether a supported compute device is actually exposed to the guest. A host GPU or virtual display adapter alone does not establish compute acceleration.

Avoid installing GPU drivers blindly: identify hardware, kernel and compatibility first. Driver remediation and GPU acceleration were not verified. CPU inference may remain an appropriate fallback.

## 5. Slow responses or resource exhaustion
Inspect RAM, swap, storage and CPU/GPU resource usage. Compare the same model, prompt and context settings under repeatable conditions. Do not claim throughput or speed improvements without recorded measurements.

## 6. Data persistence and security
Identify where model files and UI state reside based on the actual installation. Protect accounts and API keys, restrict network exposure, review updates and back up appropriate state. Avoid publishing chats, credentials or database files. No production security audit was performed.

## Acceptance checklist
- Ollama service running and local API responding.
- Intended model listed and responding to a benign prompt.
- UI backend connection verified from its actual runtime.
- Model response captured in the UI.
- CPU/GPU allocation inspected while model is loaded.
- Storage, access controls and backup location reviewed.

These are proposed acceptance tests; outstanding results must be recorded rather than assumed.
