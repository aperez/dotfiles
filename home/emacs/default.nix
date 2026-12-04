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
          find build -name 'base16-*-theme.el' ! -name 'base16-default-dark-theme.el' -delete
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

  xdg.configFile."emacs/early-init.el".source =
    config.lib.file.mkOutOfStoreSymlink "${config.my.dotfiles}/home/emacs/early-init.el";
  xdg.configFile."emacs/init.el".source =
    config.lib.file.mkOutOfStoreSymlink "${config.my.dotfiles}/home/emacs/init.el";

  xdg.configFile."emacs/${host}-early.el".text = ''
    ;;; -*- lexical-binding: t -*-

    (push '(font . "${config.my.font.name}-${toString config.my.font.size}") default-frame-alist)
    (defconst my-dotfiles "${config.my.dotfiles}")
  '';
}
