{ pkgs, ... }:
let
  sources = import ../npins;
  fd = "fd --hidden --follow";
in
{
  imports = [ "${sources.nix-index-database}/home-manager-module.nix" ];

  # comma bundled with a prebuilt nix-index database.
  programs.nix-index-database.comma.enable = true;

  home.packages = with pkgs; [
    curl
    file
    just
  ];

  programs.fish = {
    enable = true;
    interactiveShellInit = "set fish_greeting";
    # TTY login: start sway on tty1 only, other TTYs stay plain shells.
    loginShellInit = ''
      if test -z "$WAYLAND_DISPLAY"; and test (tty) = /dev/tty1
          exec sway
      end
    '';
    shellAliases = {
      cat = "bat";
      ls = "eza --group-directories-first";
      ll = "eza --group-directories-first --long --git --all --header";
      tree = "eza --tree";
    };
    shellAbbrs = {
      p = "pass";
      pc = "pass -c";
    };
  };

  home.sessionVariables = {
    EDITOR = "emacsclient -t -a nvim";
    VISUAL = "emacsclient -t -a nvim";
  };

  programs.bat.enable = true;
  programs.eza.enable = true;
  programs.ripgrep.enable = true;
  programs.htop.enable = true;
  xdg.desktopEntries.htop = {
    name = "Htop";
    noDisplay = true;
  };
  programs.jq.enable = true;
  programs.zoxide.enable = true;

  programs.fd = {
    enable = true;
    ignores = [
      ".git/"
      ".cache/"
      ".mozilla/"
      ".steam/"
    ];
  };

  programs.fzf = {
    enable = true;
    defaultCommand = fd;
    fileWidget.command = "${fd} --type=f";
    fileWidget.options = [ "--preview='bat --style=numbers --color=always {}'" ];
    changeDirWidget.command = "${fd} --type=d";
    changeDirWidget.options = [ "--preview='eza --tree --all --color=always --git-ignore {}'" ];
  };

  # Per-project environments: `use nix` in a .envrc loads ./shell.nix on cd.
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
    config.global.hide_env_diff = true;
  };

  programs.nix-your-shell.enable = true;
}
