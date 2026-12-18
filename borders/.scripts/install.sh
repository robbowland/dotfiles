#!/bin/sh

install_borders() {
  brew_install_formulas felixkratz/formulae/borders
  brew services restart borders
}

register_installer install_borders
