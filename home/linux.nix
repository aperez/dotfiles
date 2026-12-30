# Linux desktop: sway and everything that only makes sense next to it.
{ config, pkgs, ... }:
{
  imports = [ ./sway.nix ];

  home.packages = [ pkgs.pavucontrol ];

  xdg.userDirs = {
    enable = true;
    desktop = "${config.home.homeDirectory}/desktop";
    documents = "${config.home.homeDirectory}/documents";
    download = "${config.home.homeDirectory}/downloads";
    projects = "${config.home.homeDirectory}/projects";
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

  services.gpg-agent.pinentry.package = pkgs.pinentry-gnome3; # needs gcr, see hosts/common.nix

  # Tiling WM: no client-side title bar
  programs.ghostty.settings.window-decoration = "none";

  # TTY login: start sway on tty1 only, other TTYs stay plain shells.
  programs.fish.loginShellInit = ''
    if test -z "$WAYLAND_DISPLAY"; and test (tty) = /dev/tty1
        exec sway
    end
  '';

  programs.emacs.package = pkgs.emacs-pgtk;
  services.emacs.startWithUserSession = "graphical";

  xdg.desktopEntries.emacs = {
    name = "Emacs";
    noDisplay = true;
  };
  xdg.desktopEntries.emacsclient = {
    name = "Emacs";
    exec = "emacsclient --create-frame --alternate-editor= %F";
    mimeType = [ "text/plain" ];
  };

  xdg.desktopEntries.htop = {
    name = "Htop";
    noDisplay = true;
  };
}
