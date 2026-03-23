{ pkgs, antigravity-nix, ... }:

{
  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;

  home-manager.users.mishal = { pkgs, config, ... }: {
    home.stateVersion = "25.11";

    programs.git = {
      enable = true;
      settings.user = {
        name = "mishalshanavas";
        email = "mishalshanavas8@gmail.com";
      };
    };

    programs.zsh = {
      enable = true;
      dotDir = "${config.xdg.configHome}/zsh";
      autosuggestion.enable = true;
      syntaxHighlighting.enable = false;
      oh-my-zsh = {
        enable = true;
        theme = "fishy";
        plugins = [
          "git"
          "sudo"
          "z"
          "colored-man-pages"
          "extract"
          "command-not-found"
        ];
      };
      plugins = [
        {
          name = "fast-syntax-highlighting";
          src = pkgs.zsh-fast-syntax-highlighting;
          file = "share/zsh/site-functions/fast-syntax-highlighting.plugin.zsh";
        }
      ];
      initContent = ''
        _nixos_rebuild_auto() {
          local mode="$1"
          shift
          local builder_host="100.73.170.69"
          local builder_user="website"
          local builder_key="/etc/nixos/builder-key"

          if ssh -i "$builder_key" -o BatchMode=yes -o ConnectTimeout=5 -o StrictHostKeyChecking=accept-new "$builder_user@$builder_host" true >/dev/null 2>&1; then
            sudo nixos-rebuild "$mode" --fallback --flake /etc/nixos#nixos "$@"
          else
            echo "Remote builder unavailable; falling back to local build."
            sudo nixos-rebuild "$mode" --fallback --flake /etc/nixos#nixos --option builders "" "$@"
          fi
        }

        nixrebuild() { _nixos_rebuild_auto switch; }
        nixtest() { _nixos_rebuild_auto test; }
        nixupgrade() { _nixos_rebuild_auto switch --upgrade; }
      '';
      shellAliases = {
        ll = "ls -l";
        la = "ls -la";
        ".." = "cd ..";
        "..." = "cd ../..";
        kittytheme = "kitty +kitten themes";
        kittythemelive = "kitty +kitten themes --reload-in=all";
      };
    };

    programs.direnv.enable = true;

    programs.neovim = {
      enable = true;
      defaultEditor = true;
      viAlias = true;
      vimAlias = true;
      extraConfig = ''
        set number
        set relativenumber
      '';
    };

    programs.fzf = {
      enable = true;
      enableZshIntegration = true;
    };

    programs.vscode.enable = true;

    programs.kitty = {
      enable = true;
      font = {
        name = "Iosevka Term";
        size = 10.0;
      };
      settings = {
        hide_window_decorations = "yes";
        linux_display_server = "wayland";
        window_padding_width = 0;
        placement_strategy = "center";
        confirm_os_window_close = 0;

        cursor_shape = "beam";
        cursor_blink_interval = "0.0";
        cursor_beam_thickness = 1.1;
        cursor_stop_blinking_after = 0;

        enable_audio_bell = "no";
        visual_bell_duration = "0.0";
        bell_on_tab = "no";
        window_alert_on_bell = "no";

        scrollback_lines = 10000;
        wheel_scroll_multiplier = 4.0;
        touch_scroll_multiplier = 4.0;
        tab_bar_style = "hidden";
        tab_bar_min_tabs = 2;

        remember_window_size = "no";
        initial_window_width = "92c";
        initial_window_height = "21c";
        resize_in_steps = "yes";
        window_border_width = 0;

        shell_integration = "enabled";
        copy_on_select = "clipboard";
        strip_trailing_spaces = "smart";
        allow_remote_control = "yes";
        adjust_line_height = "100%";
        adjust_column_width = "100%";

        background_opacity = "1.0";
        background_blur = 0;
      };
    };

    xdg.enable = true;

    home.sessionVariables = {
      PNPM_HOME = "$HOME/.local/share/pnpm";
      NIXOS_OZONE_WL = "1";
      MOZ_ENABLE_WAYLAND = "1";
    };

    home.sessionPath = [
      "$HOME/.local/bin"
      "$HOME/.local/share/pnpm"
    ];

    fonts.fontconfig.enable = true;

    programs.command-not-found.enable = false;

    home.packages = with pkgs; [
      antigravity-nix.packages.x86_64-linux.default
      brave
      python3
      python3Packages.pip
      nodejs
      git
      gcc
      gnumake
      pnpm
      jdk17
      vim
      fastfetch
      htop
      tree
      file
      which
      zip
      unzip
      wget
      curl
      remmina
      nix-index

      wl-clipboard
      brightnessctl
      udiskie
      grim
      jq
      ffmpeg
      imagemagick
      libnotify
      kitty
      iosevka
      nautilus
    ];
  };
}
