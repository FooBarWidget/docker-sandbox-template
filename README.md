# Docker Sandbox template

This is a template for an opinionated [Docker Sandbox](https://docs.docker.com/sandboxes/) environment for developing another project.

Benefits:

- **Security**: Don't use dev tools or AI agents on the host. Develop and even edit in the sandbox, to protect against supply chain attacks and rogue AI agents. Run even the editor (such as VSCode) inside the sandbox through the browser, mitigating malicious editor extensions.
- **Team standardization**: Share the sandbox configuration with team members. Allows everyone to have a consistent, standardized development environment with expected tools and configurations. Team members can still make personal customizations.

Why use this opinionated template instead of building your own Docker Sandbox environment from scratch?

- Integrates with GitHub, applying least privilege security controls
- Sandboxes VSCode
- Provides [sandbox shell quality-of-life improvements](https://github.com/FooBarWidget/docker-sandbox-shell-improvements-mixin-kit)
- Provides [OpenCode quality-of-life improvements](https://github.com/FooBarWidget/docker-sandbox-shell-improvements-mixin-kit)

## Using this template

### Operating model

- Have one sandbox repo per code repo. Don't put them in the same repo.
  - Customize the sandbox repo for proper integration with the code repo.
- Share the sandbox repo with team members.
  - Individual team members can make personalized, non-shared customizations.

### Instructions

Clone it and setup initial file structure:

```bash
git clone https://github.com/FooBarWidget/docker-sandbox-template.git your-project
cd your-project
git rm origin
git remote add template https://github.com/FooBarWidget/docker-sandbox-template.git

git rm README.md
git mv README.project-template.md README.md
git rm LICENSE.md
```

Then customize these file contents:

- `sbxenv.yaml`:
  - Customize the name.
  - If your project is not on GitHub, remove the `secrets.github` and `bindings.github` sections.
  - Add or remove kits as-needed. Remove the jsdev-mixin-kit kit if your project does not need JavaScript/TypeScript tooling.
- `README.md`:
  - Edit the parts involving PROJECT_NAME and PROJECT_SLUG.
  - If your project is not on GitHub, edit or remove the "One-time setup per sandbox project" section.
- `kits/project-setup/project-setup.yaml`: optionally allow extra domains in your network policy, or install additional software.
