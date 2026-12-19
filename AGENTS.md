This is a [Docker Sandbox](https://docs.docker.com/sandboxes/) environment template. See `README.md` for its purpose.

Before starting work on sandbox-related matters, read the Docker Sandbox documentation.

You may be running inside the Docker Sandbox (you can check for existance of env var `SANDBOX_ID` at the start of the session). If so, then know this:

- Network access is restricted to a host allowlist. Ask the user if you need access. Ask for the minimum necessary scope (HTTP method and path pattern).
- You have passwordless sudo access.
