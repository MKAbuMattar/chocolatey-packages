# Agent Package Manager Chocolatey Package

### What is Agent Package Manager?

An open-source dependency manager for the agent supply chain.

One manifest, one lockfile and one org policy for the skills, plugins and MCP servers your agents load, with the harnesses and marketplaces you already use.

GitHub Copilot | Claude Code | Grok Build | Cursor | OpenCode | Codex | Gemini CLI | Windsurf | Kiro | Pi

### Why APM

What a coding agent loads decides what it knows and what it can do: skills, instructions, prompts, agents, hooks, plugins and MCP servers. Today teams copy those files between repositories and hand-edit MCP config for every tool. The copies drift, nobody can say which version a repository follows, and nothing reproduces the setup on the next laptop or in CI.

**APM treats them as dependencies.** Declare them once in `apm.yml`. `apm install` writes each one in every harness's own format and records the exact commit, plus a SHA-256 hash of every file it wrote, in `apm.lock.yaml`. Think `package.json` and `package-lock.json`, or `Cargo.toml` and `Cargo.lock`, for your agents, with transitive dependency resolution included.
