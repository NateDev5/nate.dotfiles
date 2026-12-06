# nate.dotfiles

openSUSE Tumbleweed + niri + noctalia setup, managed with [chezmoi](https://chezmoi.io).

## New machine

```sh
sudo zypper in -y chezmoi git
chezmoi init --apply https://github.com/NateDev5/nate.dotfiles.git --branch noctalia
```

`init` asks for your git name and email and whether the machine has an NVIDIA GPU.
Then `apply` runs, in this order:

1. `run_onchange_before_10-zypper-packages.sh`: adds the repos (Packman, Noctalia, LibreWolf, NetBird, Microsoft, zsh plugins),
   switches multimedia packages to Packman, installs everything in `.chezmoidata/packages.yaml`, plus Bitwarden, Vesktop and Trilium from their upstream RPMs.
2. Writes all the dotfiles into `~` and clones the nvim config (`nate.nvim`) into `~/.config/nvim`.
3. `run_once_after_20-system-setup.sh`: sets zsh as the login shell, adds you to the `docker` group, configures greetd with the noctalia greeter and enables services.
4. `run_once_after_30-user-tools.sh`: installs fnm + Node LTS, Claude Code, Ollama, sqlc and the Azure CLI.

Reboot when it finishes.

## Manual steps afterwards

- **Bitwarden**: log in, enable *Settings → SSH agent* (the shell config points `SSH_AUTH_SOCK` at `~/.bitwarden-ssh-agent.sock`).
  After that, switch the repo to SSH: `chezmoi cd && git remote set-url origin git@github.com:NateDev5/nate.dotfiles.git`
- **JetBrains Toolbox**: download from jetbrains.com/toolbox-app and run it once. It sets up its own autostart.
- **Antigravity**: run its installer.
- **NetBird**: `netbird up`.
- **OpenCloud**, **Proton VPN**, **Thunderbird**, **Steam**: sign in.
- **Ollama models**: `ollama pull <model>` (this machine has `qwen3-coder-32k`).

## Day to day

```sh
chezmoi re-add               # pull edits you made to tracked files into the repo
chezmoi add ~/.config/foo    # start tracking something new
chezmoi diff / chezmoi apply # preview / apply repo -> home
chezmoi cd                   # go to the repo to commit and push
```

Add packages to `.chezmoidata/packages.yaml`. The next `chezmoi apply` installs them.

Not tracked on purpose: SSH keys, `~/.config/opencode/service.json` (it contains a password), browser profiles, app caches.
