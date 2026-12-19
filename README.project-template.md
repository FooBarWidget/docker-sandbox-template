# Docker Sandbox environment for (PROJECT_NAME)

This is a [Docker Sandbox](https://docs.docker.com/sandboxes/) environment for developing [(PROJECT_NAME)](https://link-to-project). `project/` provides access to (PROJECT_NAME)'s code project; it is typically a symlink to a directory outside this sandbox repository.

Why a sandbox:
Don't use dev tools or AI agents on the host. Develop and even edit in the sandbox, to protect against supply chain attacks and rogue AI agents. Run even the editor (such as VSCode) inside the sandbox through the browser, mitigating malicious editor extensions.

> [!NOTE]
> This sandbox was created with the help of [FooBarWidget/docker-sandbox-template](https://github.com/FooBarWidget/docker-sandbox-template).

# Using this sandbox

## One-time setup per host

Read [this document](doc/ONE-TIME-HOST-SETUP.md).

## One-time or infrequent setup for this sandbox specifically

### Link project directory

```bash
ln -s /path-to-PROJECT_NAME project
```

### Sandbox resource usage and ports

Edit `sbxenv.yaml` and customize these. Do not push these changes back to the repo, they're meant to be local to you only.

- `agent`: keep `opencode` or set to `claude`.
- `memory` and `cpus`. If planning to use the sandboxed VSCode, you need more memory.
- If using OpenCode but not with OpenAI, customize `opencode_explore_model`.
- Optionally customize the ports. Ensure no conflicts with other sandboxes' ports.

### GitHub credentials (also every time token renews)

Setup a GitHub personal access token, scoped to this specific repo, and provide it Docker Sandbox.

- Create it [here](https://github.com/settings/personal-access-tokens/new).
- Never set these permissions:
  - Administration (read-write)
  - Secrets (any access level)

Then store it in your OS keychain:

- macOS:

  ```bash
  SANDBOX_NAME=$(grep '^name: ' sbxenv.yaml | sed 's|.*: ||')
  security add-generic-password -a "$USER" -T "" -U -s "github-pat/$SANDBOX_NAME" -w
  ```

- Linux:

  ```bash
  SANDBOX_NAME=$(grep '^name: ' sbxenv.yaml | sed 's|.*: ||')
  secret-tool store --label="GitHub PAT for $SANDBOX_NAME" service "$SANDBOX_NAME" account github-pat
  ```

## Daily sandbox usage

Tools (these commands also auto-create the sandbox):

- Start a shell: `./bash.sh`
- Run OpenCode: `./opencode.sh` or `./opencode-web.sh`

Lifecycle commands:

- Stop sandbox: `./stop.sh`
- Destroy sandbox: `./destroy.sh`

### Using the sandboxed VSCode

```bash
./vscode.sh
```

**NOTE**: many key bindings such as Cmd+W conflict with the browser. To remedy this, open in browser "app mode", per the instructions.

We also recommend these user settings:

```json
{
  "window.menuBarVisibility": "classic",
  "extensions.autoUpdate": "off",
  "extensions.autoCheckUpdates": false
}
```
