# nate.dotfiles

openSUSE Tumbleweed + niri + noctalia setup, managed with [chezmoi](https://chezmoi.io).

## New machine

```sh
sudo zypper in -y chezmoi git
chezmoi init --apply https://github.com/NateDev5/nate.dotfiles.git --branch noctalia
```

## Day to day

```sh
chezmoi re-add               # pull edits you made to tracked files into the repo
chezmoi add ~/.config/foo    # start tracking something new
chezmoi diff / chezmoi apply # preview / apply repo -> home
chezmoi cd                   # go to the repo to commit and push
```

Add packages to `.chezmoidata/packages.yaml`. The next `chezmoi apply` installs them.
