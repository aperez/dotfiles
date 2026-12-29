# Sway itself is installed by programs.sway in hosts/common.nix; this only
# writes its config. Keybindings are sway's defaults plus the changes below.
{
  config,
  lib,
  pkgs,
  ...
}:
let
  mod = "Mod4";
  wpctl = "${pkgs.wireplumber}/bin/wpctl";
  grim = lib.getExe pkgs.grim;
  slurp = lib.getExe pkgs.slurp;
  wl-copy = "${pkgs.wl-clipboard}/bin/wl-copy";
  bar = pkgs.writeShellScript "sway-bar" ''
    while true; do
        datetime=$(date +'%Y-%m-%d %X')
        capacity=""

        if [ -f /sys/class/power_supply/BAT0/capacity ]; then
            capacity="[$(cat /sys/class/power_supply/BAT0/capacity)%] "
        fi

        echo "$capacity$datetime"
        sleep 1
    done
  '';
in
{
  home.packages = [
    pkgs.grim
    pkgs.slurp
    pkgs.wl-clipboard
    pkgs.wmenu
  ];

  programs.swaylock = {
    enable = true;
    settings.color = "323232";
  };

  wayland.windowManager.sway = {
    enable = true;
    package = null;
    checkConfig = false; # needs a sway package to check against

    config = {
      modifier = mod;
      terminal = "ghostty";
      menu = "${lib.getExe pkgs.j4-dmenu-desktop} --no-generic --display-binary-base --term=ghostty --dmenu='${pkgs.wmenu}/bin/wmenu -i'";
      defaultWorkspace = "workspace number 1";
      fonts = {
        names = [ config.my.font.name ];
        size = 11.0;
      };

      input."*".xkb_options = config.my.xkbOptions;

      # mkOptionDefault keeps sway's default bindings and layers these on top.
      keybindings = lib.mkOptionDefault {
        "${mod}+h" = "splith";
        "${mod}+b" = "exec firefox";
        "${mod}+m" = "exec emacsclient --create-frame --alternate-editor=''";
        "${mod}+p" = "exec spotify";
        "${mod}+Escape" = "exec swaylock -f";
        # Default uses -b, which runs `swaymsg exit` inside a terminal.
        "${mod}+Shift+e" =
          "exec swaynag -t warning -m 'Exit sway? This ends your Wayland session.' -B 'Yes, exit sway' 'swaymsg exit'";

        "${mod}+minus" = "workspace back_and_forth";
        "${mod}+equal" = "workspace back_and_forth";
        "${mod}+grave" = "workspace back_and_forth";

        # Arrow keys only: drop the default vim-style hjkl focus/move keys.
        "${mod}+j" = null;
        "${mod}+k" = null;
        "${mod}+l" = null;
        "${mod}+Shift+h" = null;
        "${mod}+Shift+j" = null;
        "${mod}+Shift+k" = null;
        "${mod}+Shift+l" = null;
        # $mod+minus no longer shows the scratchpad, so don't send windows there.
        "${mod}+Shift+minus" = null;

        "--locked XF86AudioMute" = "exec ${wpctl} set-mute @DEFAULT_AUDIO_SINK@ toggle";
        "--locked XF86AudioLowerVolume" = "exec ${wpctl} set-volume @DEFAULT_AUDIO_SINK@ 5%-";
        "--locked XF86AudioRaiseVolume" = "exec ${wpctl} set-volume @DEFAULT_AUDIO_SINK@ 5%+";
        "--locked XF86AudioMicMute" = "exec ${wpctl} set-mute @DEFAULT_AUDIO_SOURCE@ toggle";

        "Print" = "exec ${grim}";
        "Shift+Print" = "exec ${grim} -g \"$(${slurp})\" - | ${wl-copy}";

        # Rebound in extraConfig so workspace 10 sorts last
        "${mod}+0" = null;
        "${mod}+Shift+0" = null;
      };

      bars = [
        {
          position = "bottom";
          statusCommand = "${bar}";
          fonts = {
            names = [ config.my.font.name ];
            size = 12.0;
          };
          colors = {
            statusline = "#ffffff";
            background = "#323232";
            inactiveWorkspace = {
              border = "#32323200";
              background = "#32323200";
              text = "#5c5c5c";
            };
          };
        }
      ];
    };

    extraConfig = ''
      bindsym ${mod}+0 workspace number 10
      bindsym ${mod}+Shift+0 move container to workspace number 10
    '';
  };
}
