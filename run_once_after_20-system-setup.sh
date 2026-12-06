#!/usr/bin/env bash
set -euo pipefail

echo ">>> Default shell -> zsh"
if [ -x /bin/zsh ]; then
  [ "$(getent passwd "$USER" | cut -d: -f7)" = /bin/zsh ] || sudo chsh -s /bin/zsh "$USER"
else
  echo "!!! zsh not installed, keeping current shell"
fi

echo ">>> Groups"
sudo usermod -aG docker "$USER" || true

echo ">>> greetd -> noctalia greeter"
if [ -x /usr/bin/noctalia-greeter-session ]; then
  sudo tee /etc/greetd/config.toml >/dev/null <<'TOML'
[terminal]
vt = 1

[default_session]
command = "/usr/bin/noctalia-greeter-session"
user = "greeter"
TOML
  sudo systemctl disable display-manager.service 2>/dev/null || true
  sudo systemctl enable greetd.service
  sudo systemctl set-default graphical.target
else
  echo "!!! noctalia-greeter-session missing, greetd not configured"
fi

echo ">>> Services"
for svc in docker netbird bluetooth firewalld sshd; do
  systemctl list-unit-files "$svc.service" &>/dev/null && sudo systemctl enable --now "$svc.service" || true
done

echo "Done. Log out/in (or reboot) for the shell, group and greeter changes."
