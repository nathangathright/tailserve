# tailserve

A [Claude Code skill](https://docs.anthropic.com/en/docs/claude-code/skills) that teaches Claude how to preview web projects over Tailscale.

Covers three approaches:

- **Direct tailnet access** — bind to `0.0.0.0`, access via `http://<hostname>:<port>`
- **`tailscale serve`** — automatic HTTPS, path-based routing for multiple projects
- **`tailscale funnel`** — public sharing via the internet

Includes framework-specific commands for Vite, Next.js, Astro, Wrangler, Django, Flask, Express, and static servers.

## Install

```bash
git clone https://github.com/nathangathright/tailserve.git ~/Developer/tailserve
~/Developer/tailserve/install.sh
```

## What it does

The installer creates symlinks so Claude Code discovers the skill automatically:

```
~/.agents/skills/tailserve -> ~/Developer/tailserve
~/.claude/skills/tailserve -> ../../.agents/skills/tailserve
```

## Uninstall

```bash
rm ~/.claude/skills/tailserve
rm ~/.agents/skills/tailserve
rm -rf ~/Developer/tailserve
```

## License

MIT
