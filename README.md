# Docker Sandbox template

This is a template for an opinionated [Docker Sandbox](https://docs.docker.com/sandboxes/) environment for developing another project. Don't use dev tools or AI agents on the host. Develop and even edit in the sandbox, to protect against supply chain attacks and rogue AI agents. Run even the editor (such as VSCode) inside the sandbox through the browser, mitigating malicious editor extensions.

## Using this template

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
  - If your project is not on Github, remove the `secrets.github` and `bindings.github` sections.
- `README.md`:
  - Edit the parts involving PROJECT_NAME and PROJECT_SLUG.
  - If your project is not on Github, edit or remove the "One-time setup per sandbox project" section.
- `kits/project-setup/project-setup.yaml`: optionally allow extra domains in your network policy, or install additional software.
