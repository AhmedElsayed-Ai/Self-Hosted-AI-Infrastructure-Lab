# Deployment reference and architecture notes

Historical steps reported in the August 2026 conversation:
- Ollama installed on Kali Linux and running under systemd.
- Model command: `ollama run qwen2.5-coder:7b`.
- Download and interactive prompt were reported.
- CPU-only warning was reported subsequently.

The user later confirmed installation and connection of Open WebUI. The original UI installation command, runtime and configuration were not supplied.

## Reference checks (not an executed installation transcript)

```sh
systemctl status ollama --no-pager
ollama list
ollama ps
curl --max-time 5 http://127.0.0.1:11434/api/tags
journalctl -u ollama -n 50 --no-pager
```

The default Ollama loopback URL is an example; inspect actual service configuration. Do not expose it outside the authorized environment. Logs can contain sensitive information.

The submitted Open WebUI source archive includes an upstream example Compose manifest with two services and an internal Ollama URL of http://ollama:11434. This is an upstream example, not evidence Ahmed ran that configuration. If the actual deployment uses a native Ollama host service, the network path will differ.

Use the official documentation for installation requirements and version-specific configuration:
- https://docs.openwebui.com/
- https://docs.ollama.com/

No upstream code or installation script is copied into this repository. The diagnostic helper and diagrams are newly assembled portfolio materials, not historical deliverables.
