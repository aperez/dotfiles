{
  config,
  host,
  pkgs,
  ...
}:
{
  programs.emacs = {
    enable = true;
    package = pkgs.emacs-pgtk;
    overrides = _self: super: {
      # Only build the one theme init.el loads, not all 364.
      base16-theme = super.base16-theme.overrideAttrs (old: {
        postPatch = (old.postPatch or "") + ''
          find build -name 'base16-*-theme.el' ! -name 'base16-0x96f-theme.el' -delete
        '';
      });
    };
    extraPackages = epkgs: [
      epkgs.base16-theme
      epkgs.consult
      epkgs.corfu
      epkgs.envrc
      epkgs.magit
      epkgs.marginalia
      epkgs.nix-ts-mode
      epkgs.orderless
      epkgs.treesit-grammars.with-all-grammars
      epkgs.vertico
    ];
  };

  services.emacs = {
    enable = true;
    startWithUserSession = "graphical";
  };

  xdg.desktopEntries.emacs = {
    name = "Emacs";
    noDisplay = true;
  };
  xdg.desktopEntries.emacsclient = {
    name = "Emacs";
    exec = "emacsclient --create-frame --alternate-editor= %F";
    mimeType = [ "text/plain" ];
  };

  xdg.configFile."emacs/early-init.el".source = ./early-init.el;
  xdg.configFile."emacs/init.el".source = ./init.el;

  xdg.configFile."emacs/${host}-early.el".text = ''
    ;;; -*- lexical-binding: t -*-

    (push '(font . "${config.my.font.name}-${toString config.my.font.size}") default-frame-alist)
  '';
}
