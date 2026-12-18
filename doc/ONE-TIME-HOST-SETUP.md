# Sandbox usage: one-time host setup

Perform these steps on the host, outside any sandboxes.

## Required

1. Install and configure [Docker Desktop](https://docs.docker.com/desktop/) (or just plain Docker if you're on Linux)

   - Ensure you're logged in.

2. Install and configure [Docker Sandbox](https://docs.docker.com/ai/sandboxes/):

   1. Login Docker Sandbox: `sbx login`
   2. Configure "balanced" policy:

      ```bash
      sbx policy init balanced
      ```
  
   3. Disable SSH agent forwarding:

      ```bash
      sbx settings get ssh.agentForwardingEnabled
      ```

   4. Add FooBarWidget to allowed sources:

      ```bash
      sbx settings set kit.allowedSources '["docker.io/","dhi.io/","github.com/FooBarWidget/"]'
      ```

## Conditional

- Setup ChatGPT subscription credentials:

  1. Run: `sbx secret set openai --oauth`
  2. Setup bindings for OpenAI credentials. In `~/.config/sbx/credentials.yaml`:

     ```yaml
     bindings:
       openai:
         oauth:
           domains:
             - auth.openai.com
             - chatgpt.com
     ```

- Setup Claude subscription credential bindings:

  In `~/.config/sbx/credentials.yaml`:

  ```yaml
  bindings:
    anthropic:
      oauth:
        domains:
          - platform.claude.com
          - api.anthropic.com
  ```
