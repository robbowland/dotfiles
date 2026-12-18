#!/bin/sh

install_yabai() {
  brew_install_formulas asmvik/formulae/yabai jq

  # The sudoers rule matches one yabai binary, so keep `brew upgrade` from
  # replacing it; the yabai-upgrade fish function upgrades it instead.
  brew pin yabai
  "$HOME/.config/yabai/.scripts/refresh-sudoers"

  if command -v yabai >/dev/null 2>&1; then
    yabai --restart-service >/dev/null 2>&1 || yabai --start-service >/dev/null 2>&1 || true
  fi

  echo "Remember to grant yabai Accessibility permission." >&2
}

register_installer install_yabai
