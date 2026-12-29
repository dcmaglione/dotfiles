# dotfiles

This repo contains the configuration to setup my machines. This is using [chezmoi](https://chezmoi.io/), the dotfile manager to setup the install.

## How to run

```bash
export YOUR_GITHUB_USERNAME=dcmaglione
sh -c "$(curl -fsLS https://get.chezmoi.io)" -- init --apply --ssh $YOUR_GITHUB_USERNAME
```
