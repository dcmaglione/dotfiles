# dotfiles

This repo contains the configuration to setup my machines. This is using [Chezmoi](https://chezmoi.io/), the dotfile manager to setup the install.

This automated setup is currently only configured for Fedora machines.

## How to run

```bash
export YOUR_GITHUB_USERNAME=dcmaglione
sh -c "$(curl -fsLS https://get.chezmoi.io)" -- init --apply $YOUR_GITHUB_USERNAME
```
