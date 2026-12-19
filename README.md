# Docker Sandbox template

This is a template for an opinionated [Docker Sandbox](https://docs.docker.com/sandboxes/) environment for developing another project.

Benefits:

- **Security**: Don't use dev tools or AI agents on the host. Develop and even edit in the sandbox, to protect against supply chain attacks and rogue AI agents. Run even the editor (such as VSCode) inside the sandbox through the browser, mitigating malicious editor extensions.
- **Team standardization**: Share the sandbox configuration with team members. Allows everyone to have a consistent, standardized development environment with expected tools and configurations. Team members can still make personal customizations.

Why use this opinionated template instead of building your own Docker Sandbox environment from scratch?

- Integrates with GitHub, applying [least privilege security controls](#github-integration-with-least-privilege)
- Sandboxes VSCode
- Provides [sandbox shell quality-of-life improvements](https://github.com/FooBarWidget/docker-sandbox-shell-improvements-mixin-kit)
- Provides [OpenCode quality-of-life improvements](https://github.com/FooBarWidget/docker-sandbox-shell-improvements-mixin-kit)

## Using this template

This section is for maintainers creating a sandbox repository for a specific project.

When setup is complete, [README.project-template.md](README.project-template.md) is renamed to `README.md`. That resulting README is the end-user guide for team members working in the sandbox; it documents host setup, project linking, credentials, and daily commands.

### Operating model

- Have one sandbox repo per code repo. Don't put them in the same repo.

  ```
  ~/projects/acme-sandbox/   -> sandbox repo
  ~/projects/acme            -> code repo (referenced from acme-sandbox)
  ```

- Customize the sandbox repo for proper integration with the code repo. For example, by setting the proper name, resource allocations, setup instructions, etc.

  ```
  From FooBarWidget/docker-sandbox-template
  -> Create your-project-sandbox
     - Customize name
     - Customize settings
     - Customize docs
     - etc
  ```

- Share the sandbox repo with team members.

  ```bash
  # A team member:
  git clone https://github.com/yourorg/your-project-sandbox.git
  ```

  Individual team members can still make personalized, non-shared customizations.

### GitHub integration with least privilege

Give AI agents enough GitHub access to do useful development work without unnecessarily exposing privileged repository operations.

- **Repository-scoped credentials**: Uses fine-grained personal access tokens instead of granting the sandbox access to your regular GitHub CLI credentials.
- **Secure credential storage**: Tokens are stored in the host's OS keychain and injected into requests by Docker Sandbox's network proxy. They aren't exposed to processes inside the sandbox.
- **Fine-grained network restrictions**: GitHub's token permissions are sometimes too broad. For example, the permission needed to push code also allows release management and triggering certain workflows. The template restricts these additional capabilities through HTTP-level network policies.

| Operation                                          | Sandbox access       |
| -------------------------------------------------- | -------------------- |
| Clone, fetch and push code                         | Allowed              |
| Create and manage pull requests                    | Allowed via REST API |
| Create, modify or delete releases                  | Blocked              |
| Upload release artifacts                           | Blocked              |
| Trigger repository_dispatch events                 | Blocked              |
| Bypass secret-scanning push protection via the API | Blocked              |
| Modify dependency inventory through the API        | Blocked              |
| Delete CodeQL databases                            | Blocked              |
| Access the GraphQL API                             | Blocked              |

These controls complement GitHub branch protection and repository rulesets rather than replacing them.

### Template adoption instructions

Clone it and setup initial file structure:

```bash
git clone https://github.com/FooBarWidget/docker-sandbox-template.git your-sandbox-name
cd your-sandbox-name
git remote rm origin

git rm AGENTS.md README.md LICENSE.md
git mv README.project-template.md README.md
git mv AGENTS.project-template.md AGENTS.md
```

Then customize these file contents:

- `sbxenv.yaml`:
  - Customize the name.
  - If your project is not on GitHub, remove the `secrets.github` and `bindings.github` sections.
  - Add or remove kits as-needed. Remove the jsdev-mixin-kit kit if your project does not need JavaScript/TypeScript tooling.
- `README.md`:
  - Edit the parts involving PROJECT_NAME.
  - If your project is not on GitHub, edit or remove the "Github credentials" section.
- `kits/project-setup/project-setup.yaml`: optionally allow extra domains in your network policy, or install additional software.

Then push your repo.

If you ever need to pull in changes from newer template versions:

```bash
git remote add template https://github.com/FooBarWidget/docker-sandbox-template.git
git fetch template
git merge template/main
```
