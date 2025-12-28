{ config, pkgs, ... }:

{
  home.username = "trent";
  home.homeDirectory = "/home/trent";
  home.stateVersion = "25.11";
  
  home.sessionVariables = {
    MOX_ENABLE_WAYLAND = "1";
    };

   home.packages = with pkgs; [
    vim
    wget
    git
    xdg-utils
    fastfetch
    busybox
    pciutils
    btop
    prismlauncher
    ngrok
    jdk
    discord
    nicotine-plus
    efibootmgr
    rpcs3
    libreoffice
    home-manager
    ffmpeg
    obs-studio
    eza
    bat
    zoxide
    fzf
    ripgrep
    fd
    gparted
    lmms
    audacity
    asciiquarium
    wofi
    swaybg
    sxiv
    pavucontrol
  ];
  
  programs.firefox.enable = true;
  programs.zoxide.enable = true;
  
  services.mako = {
    enable = true;
    settings = {
      default-timeout = 6000;
      font = "Hack 10";
      };
    };

  wayland.windowManager.sway = {
    enable = true;
    config = {
      output.DP-1.mode = "1920x1080@179.998hz";
      bars = [ ];
      startup = [{command = "swaybg --image ~/Pictures/wallpapers/1765074716866339.jpg";}];
      gaps = {
        inner = 0;
	outer = 3;
        smartBorders = "on";
        smartGaps = true;
        };
      fonts = {
        names = ["Hack"];
        size = 11.0;
        };
      colors.focused = {
        background = "#78a1bb";
        border = "#78a1bb";
        childBorder = "#78a1bb";
        indicator = "#2e9ef4";
        text = "#eeeeee";
        };
      };
    extraOptions = ["--unsupported-gpu"];
    extraConfig = ''
      workspace number 1
      exec waybar

      for_window [app_id="mpv"] floating enable

      set $term kitty
      set $mod Mod4

      bindsym $mod+Return exec $term
      bindsym $mod+Shift+Escape exec "swaymsg exit"
      bindsym $mod+Shift+q kill

      bindsym $mod+f fullscreen toggle
      bindsym $mod+v floating toggle
      bindsym $mod+r exec "wofi --show drun"

      bindsym $mod+Shift+h move left
      bindsym $mod+Shift+j move down
      bindsym $mod+Shift+k move up
      bindsym $mod+Shift+l move right

      bindsym $mod+1 workspace number 1
      bindsym $mod+2 workspace number 2
      bindsym $mod+3 workspace number 3
      bindsym $mod+4 workspace number 4
      bindsym $mod+5 workspace number 5
      bindsym $mod+6 workspace number 6
      bindsym $mod+7 workspace number 7
      bindsym $mod+8 workspace number 8
      bindsym $mod+9 workspace number 9
      bindsym $mod+0 workspace number 10
      '';
    };
  
  programs.wofi.settings.run-shell-command = true;

  programs.kitty = {
    enable = true;
    font.name = "Hack";
    font.size = 10;
    settings = {
      background_opacity = 0.8;
      allow_remote_control = "yes";
      };
    };

  programs.mpv = {
    enable = true;
    config = {
      force-window = "yes";
      keep-open = "yes";
      save-position-on-quit = "yes";
      audio-display = "attachment";
      input-ipc-server = "/tmp/mpv-socket";
      };
    };

  programs.ranger = {
    enable = true;
    settings = {
      preview_images = true;
      preview_images_method = "kitty";
      };
    };

  programs.waybar = {
    enable = true;
    settings = {
      mainBar = {
        layer = "top";
        position = "bottom";
        height = 24;
        spacing = 0;
        modules-left = ["clock" "sway/workspaces"];
        modules-center = [];
        modules-right = ["pulseaudio" "cpu" "memory" "disk"];
        clock.format = "{:%I:%M %p}";
        };
      };
    };

  programs.waybar.style = 
  let c = {
    black = "#000000";
    theme = "#78a1bb";
    white = "#eeeeee";
    };
  in
    ''
    * {
    color: ${c.white};
    font-family: Hack;
    font-size: 11px;
    padding: 0 3px;
    margin: 0;
    min-height: 0;
    }
    window#waybar {
      background: ${c.black};
      border-top: 2px solid ${c.theme};
      color: ${c.black};
    }
    #workspaces button:hover {
      background: ${c.black};
      color: ${c.white};
    }
    '';
       
  programs.fish = {
    enable = true;
    shellInit = ''
      starship init fish | source
      '';
    shellAliases = {
      nixedit = "sudo vim /etc/nixos/configuration.nix";
      pkgedit = "sudo vim /etc/nixos/home.nix";
      fetch = "fastfetch";
      nrs = "sudo nixos-rebuild switch --flake /etc/nixos";
      mcs = "ngrok tcp 25565 --url 5.tcp.ngrok.io:29753";
      phish = "asciiquarium";
    };
  };

  programs.fastfetch = {
    enable = true;
    settings = {
      logo.source = "nixos_small";
      modules = [
        { type = "datetime"; key = "Date"; format = "{1}-{3}-{11}"; }
        { type = "datetime"; key = "Time"; format = "{14}:{17}:{20}"; }
        "separator"
        "os"
        "kernel"
        "cpu"
        "gpu"
        "memory"
        "player"
        "media"
      ];
    };
  };

  programs.starship = {
    enable = true;
    settings = {
      add_newline = false;
      format = "$directory$git_branch$git_status$nodejs$rust$python$cmd_duration\n$character";
    };
  };
}
