{ pkgs, lib, ... }:

{
  # https://devenv.sh/packages/
  packages = [
    pkgs.git
    pkgs.jq
    pkgs.tree
    pkgs.stdenv.cc.cc.lib
  ];

  enterTest = ''
    make build
    make test
  '';

  # https://devenv.sh/scripts/
  scripts.schwifty.exec = "$DEVENV_ROOT/dist/schwifty $@";
  scripts.schwifty-src.exec = "$DEVENV_ROOT/.venv/bin/python $DEVENV_ROOT/schwifty-cli/__main__.py $@";

  # https://devenv.sh/languages/
  languages.python = {
    enable = true;
    package = pkgs.python311;
    venv.enable = true;
    venv.requirements = ./requirements.txt;
  };

  # https://devenv.sh/integrations/codespaces-devcontainer/
  devcontainer.enable = true;
}