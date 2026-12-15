# maki_config

Config for [maki](https://github.com/tontinton/maki), symlinked into `~/.config/maki/`.

| File | Role |
| ---- | ---- |
| `providers.toml` | Tracked. Points maki's built-in `aperture` provider at `http://ai/v1` (Tailscale Aperture) |
| `mcp.toml.tpl` | Tracked source. Rendered to the gitignored `mcp.toml` by `~/git/bashrc/.bash_aliases` via `envsubst '$HONCHO_MCP'` |
| `AGENTS.md` | Gitignored. Built at shell startup by concatenating `opencode_config/rules.md`, `linux_setup/docker/honcho/agent-instructions.md` and `claude_config/CLAUDE.md`, the same sources opencode loads. maki reads one global file and has no include syntax |
| `.env` | Gitignored. `CONTEXT7_API_KEY` (see `.env.example`) |

MCP servers match the other harnesses: honcho, backlog, context7, serena.

Setup on a new machine:

```bash
ln -sf ~/git/maki_config/providers.toml ~/.config/maki/providers.toml
ln -sf ~/git/maki_config/mcp.toml ~/.config/maki/mcp.toml
ln -sf ~/git/maki_config/AGENTS.md ~/.config/maki/AGENTS.md
ln -sf ~/git/maki_config/init.lua ~/.config/maki/init.lua
ln -sfn ~/git/maki_config/themes ~/.config/maki/themes
```

maki expands `${VAR}` only in `headers` and `environment`, not in `url` or `command`, which is why the Honcho URL goes through `envsubst`.

## Provider logins

Sign-ins live in maki's state directory, not in this repo. Check them with `maki auth status`.

| Provider | Login |
| ---- | ---- |
| OpenAI (Codex / ChatGPT subscription) | `maki auth login openai`, or set `OPENAI_API_KEY` |
| GitHub Copilot | `maki auth login copilot` imports an existing sign-in from `~/.config/github-copilot/`, or set `GH_COPILOT_TOKEN` |
| Aperture | No login. `providers.toml` sets `base_url = "http://ai"`, without `/v1`, because maki appends the API paths itself |

### Not available

- **Anthropic subscription:** maki only accepts `ANTHROPIC_API_KEY`. Its README says Claude OAuth is against ToS, so a Claude Pro or Max login does not work.
- **Kiro:** maki has no Kiro provider. opencode uses the `@servoy/opencode-kiro-auth` plugin; maki would need a Lua provider plugin.

### Aperture subscription providers

`aperture/anthropic-sub/*` and `aperture/openai-sub/*` appear in `maki models` but do not work from maki. They are passthrough providers in `aperture.hujson` that expect the client to send its own subscription OAuth token. maki's built-in `aperture` provider speaks OpenAI chat only (Aperture answers 404 for the Anthropic models). Custom providers using the `anthropic` and `openai-responses` protocols with a dummy key failed with `authentication failed`. Only the self-hosted models (`local/coding`, `qwen4-35b-a3b`, `Inkling-2-Mini`) work through Aperture.
