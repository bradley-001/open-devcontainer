# Open DevContainer

A general-purpose Arch Linux developer container. It comes with all major languages and uses oh-my-zsh with plugins for a nicer terminal experience.

## How to Use

You need Docker, VS Code and the [Dev Containers](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers) extension.

1. Add this to `.devcontainer/devcontainer.json` in your project:

   ```json
   {
     "name": "your-project",
     "image": "ghcr.io/bradley-001/open-devcontainer:latest"
   }
   ```

2. Run **Dev Containers: Reopen in Container** from the command palette.

To pin a version, replace `latest` with a tag such as `v1.0.0`.

## What's Included

| Area      | Tools                                                                     |
| --------- | ------------------------------------------------------------------------- |
| Languages | Rust, Go, Node (LTS, via nvm), Python (via uv), Bun, Java (via sdkman)    |
| Web       | Vite+ (`vp`)                                                              |
| C and C++ | gcc, clang, cmake, ninja                                                  |
| Shell     | zsh with oh-my-zsh, fzf, autosuggestions and syntax highlighting          |
| Utilities | git, ssh, gpg, ripgrep, curl, wget, vim, nano, dig, nslookup, zip, man    |

## Defaults

- You work as the `vscode` user, with passwordless `sudo`.
- Ports 3000 to 3003 are forwarded.
- Add your own settings to your project's `devcontainer.json`.

## Git and SSH

Git rebases on pull and signs commits and tags by default. VS Code forwards your host's SSH and GPG agents into the container, so load your keys on the host. No keys are stored in the image.

To turn signing off:

```bash
git config --global commit.gpgSign false
git config --global tag.gpgSign false
```
