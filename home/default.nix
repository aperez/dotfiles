# User environment shared by every host. Host-specific bits live in
# ../hosts/<host>/home.nix.
{ config, pkgs, ... }:
{
  imports = [
    ../modules/identity.nix
    ../modules/preferences.nix
    ./shell.nix
    ./emacs
  ];

  home.packages = with pkgs; [
    claude-code
    config.my.font.package
    nixd
    nixfmt
    npins
    noto-fonts-cjk-sans
    spotify
  ];

  fonts.fontconfig = {
    enable = true;
    defaultFonts.monospace = [ config.my.font.name ];
  };

  programs.git = {
    enable = true;
    ignores = [ ".direnv/" ];
    settings = {
      user.name = config.my.fullName;
      user.email = config.my.email;
      init.defaultBranch = "main";
    };
  };

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings."*".AddKeysToAgent = "yes";
  };
  services.ssh-agent.enable = true;

  programs.gpg.enable = true;
  services.gpg-agent.enable = true;
  programs.password-store.enable = true;

  programs.ghostty = {
    enable = true;
    settings = {
      theme = "0x96f";
      font-family = config.my.font.name;
      font-size = config.my.font.size;
      font-feature = [
        "-calt"
        "-liga"
        "-dlig"
      ];
      window-inherit-working-directory = false;
    };
  };

  programs.firefox = {
    enable = true;
    profiles.default.settings = {
      "extensions.activeThemeID" = "firefox-compact-dark@mozilla.org";
      "browser.newtabpage.enabled" = false;
      "browser.startup.homepage" = "about:blank";
    };
  };

  programs.neovim = {
    enable = true;
    vimAlias = true;
  };

  # Set once at install time; do not bump on upgrades.
  home.stateVersion = "26.11";
}
