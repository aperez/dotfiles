# User environment shared by every host. Host-specific bits live in
# ../hosts/<host>/home.nix.
{ config, pkgs, ... }:
{
  imports = [
    ../modules/identity.nix
    ../modules/preferences.nix
    ./shell.nix
    ./sway.nix
    ./emacs
  ];

  home.packages = with pkgs; [
    claude-code
    config.my.font.package
    nixd
    nixfmt
    npins
    noto-fonts-cjk-sans
    pavucontrol
    spotify
  ];

  fonts.fontconfig = {
    enable = true;
    defaultFonts.monospace = [ config.my.font.name ];
  };

  xdg.userDirs = {
    enable = true;
    documents = "${config.home.homeDirectory}/documents";
    download = "${config.home.homeDirectory}/downloads";
  };

  gtk = {
    enable = true;
    colorScheme = "dark";
    iconTheme = {
      package = pkgs.adwaita-icon-theme;
      name = "Adwaita";
    };
  };

  home.pointerCursor = {
    enable = true;
    package = pkgs.adwaita-icon-theme;
    name = "Adwaita";
    size = 24;
    gtk.enable = true;
    sway.enable = true;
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
  services.gpg-agent = {
    enable = true;
    pinentry.package = pkgs.pinentry-gnome3; # needs gcr, see hosts/common.nix
  };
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
      # Tiling WM: no client-side title bar
      window-decoration = "none";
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
