# Getting Started with Ollama for Healthcare Workers

Welcome to this beginner-friendly guide on using local LLMs with Ollama for your daily work. This guide is designed specifically for healthcare workers who want to leverage AI assistance while keeping patient data private and secure.

## What is Ollama?

Ollama is a tool that lets you run large language models locally on your computer. All processing happens on your device — no data leaves your machine. This means you can use powerful AI assistance without worrying about HIPAA compliance, internet connectivity, or third-party data exposure.

## Why Use Local LLMs in Healthcare?

- **Privacy**: Patient data never leaves your device
- **Offline-first**: Works without internet access — ideal for hospital networks
- **Cost-free**: No per-token pricing; run models on existing hardware
- **Customizable**: Configure OpenAI-compatible endpoints when needed
- **Trustworthy**: You know exactly what the model sees and stores

## Prerequisites

- A computer (laptop or desktop) with macOS, Linux, or Windows
- 8GB RAM minimum (16GB recommended for larger models)
- Approximately 2GB disk space for model downloads
- No administrative privileges required for basic setup

## Step 1: Install Ollama

### macOS

```bash
brew install ollama
```

### Linux

```bash
curl -fsSL https://ollama.com/install.sh | sh
```

### Windows

Download the installer from <https://ollama.com/download> and run it.

## Step 2: Pull a Healthcare-Friendly Model

Ollama comes with several pre-configured models. For healthcare documentation and administrative tasks, we recommend starting with a medium-sized model that balances capability and resource usage:

```bash
ollama pull phi3
```

Or for more robust performance:

```bash
ollama pull llama3.2
```

To see all available models:

```bash
ollama list
```

## Step 3: Start the Ollama Service

```bash
ollama serve
```

You should see output indicating the server is running, typically at `http://localhost:11434`.

## Step 4: Test Your Installation

Let's verify Ollama is working by running a simple query:

```bash
ollama run phi3 "Hello, how are you?"
```

You should receive a response from the model running locally on your machine.

## Step 5: Configure OpenAI-Compatible Endpoint (Optional)

If you want to use your local Ollama models with tools that expect OpenAI API format, you can configure a simple proxy. This is useful for testing or for tools that support both cloud and local endpoints.

Add this to your shell configuration (e.g., `~/.bashrc` or `~/.zshrc`):

```bash
export OLLAMA_BASE_URL=http://localhost:11434
```

Now many OpenAI-compatible tools will automatically detect your local Ollama instance.

## Common Model Commands

| Action | Command |
|--------|---------|
| List installed models | `ollama list` |
| Pull a new model | `ollama pull <model-name>` |
| Remove a model | `ollama rm <model-name>` |
| Change model for a chat | `ollama run <model-name>` |
| View model details | `ollama show <model-name>` |

## Next Steps

You've successfully installed Ollama and pulled your first model. In the following sections, we'll explore practical use cases for healthcare work, including shift documentation templates, administrative task automation, and study aids — all using your locally running LLM.

---

*Copyright 2026 Asdale Dynamics, LLC. Education only. Never medical advice.*

## Advanced: Running Multiple Models

You can have multiple models installed and switch between them:

```bash
# List all installed models
ollama list

# Switch to a different model for a chat
ollama run llama3.2 "What is a vital sign?"

# Remove a model you no longer need
ollama rm phi3
```

## Using Ollama with Other Tools

Ollama can be used with various tools and interfaces:

- **Ollama Web UI**: Access at `http://localhost:11434` in your browser
- **CLI**: The `ollama` command we've been using
- **API**: Local API at `http://localhost:11434/api/chat`
- **VS Code extension**: Ollama extension for code completion and chat
- **Python ollama library**: `pip install ollama` for programmatic access

## Security Best Practices

- Keep your Ollama server accessible only on your local machine
- Do not expose port 11434 to the internet
- Use firewall rules to restrict access if needed
- Regularly update Ollama: `brew upgrade ollama` (macOS) or `sudo apt update && sudo apt upgrade ollama` (Linux)
```

## Frequently Asked Questions

**Q: Do I need an internet connection to use Ollama?**
A: No, Ollama is designed to work offline once models are downloaded. However, you may need initial internet access to download models and check for updates.

**Q: Can I use Ollama on a restricted hospital network?**
A: It depends on the network configuration. Ollama binds to `localhost:11434` by default, so it should work within the same machine. If you need to access it from other devices on the network, you may need to configure network settings carefully and consult your IT department about HIPAA compliance.

**Q: What if I run out of disk space for models?**
A: You can remove unused models with `ollama rm <model-name>` to free disk space. Models typically range from 2GB (small) to 15GB (large).

**Q: Can I use Ollama with screen readers or accessibility tools?**
A: Yes, since Ollama operates via command line and API, it can be used with screen readers. The web UI at `http://localhost:11434` has basic accessibility support.

**Q: Is Ollama HIPAA compliant?**
A: Ollama itself is software that runs locally; HIPAA compliance depends on how you use it. Since no data leaves your device when using Ollama offline, it can support HIPAA-compliant workflows — but you must still follow all privacy and sanitation practices outlined in this guide.
