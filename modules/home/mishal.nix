# Home Manager configuration for mishal
{ pkgs, ... }:

{
  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;

  home-manager.users.mishal = { pkgs, lib, ... }: let
    # ── GNOME Extensions (single source of truth) ────────
    # Add/remove extensions here — they'll be installed AND enabled automatically.
    gnomeExtensions = with pkgs.gnomeExtensions; [
      appindicator
      clipboard-indicator
      coverflow-alt-tab
      dash-to-dock
      compact-top-bar
      just-perfection
      static-workspace-background
      clipboard-indicator

    ];
  in {
    home.stateVersion = "25.11";

    # ── Git ──────────────────────────────────────────────
    programs.git = {
      enable = true;
      settings.user = {
        name = "mishalshanavas";
        email = "mishalshanavas8@gmail.com";
      };
    };

    # ── Zsh ──────────────────────────────────────────────
    programs.zsh = {
      enable = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;

      oh-my-zsh = {
        enable = true;
        theme = "minimal";
        plugins = [ "git" "sudo" ];
      };

      shellAliases = {
        ll = "ls -l";
        la = "ls -la";
        ".." = "cd ..";
        "..." = "cd ../..";
        nixrebuild = "sudo nixos-rebuild switch --flake /etc/nixos#nixos";
        nixtest = "sudo nixos-rebuild test --flake /etc/nixos#nixos";
        nixupgrade = "sudo nixos-rebuild switch --flake /etc/nixos#nixos --upgrade";
      };

      initContent = ''
        export PNPM_HOME="$HOME/.local/share/pnpm"
        export PATH="$PNPM_HOME:$PATH"
      '';
    };

    home.sessionVariables = {
      PNPM_HOME = "$HOME/.local/share/pnpm";
    };

    home.sessionPath = [
      "$HOME/.local/bin"
      "$HOME/.local/share/pnpm"
    ];

    # ── Neovim ───────────────────────────────────────────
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

    # ── VS Code ──────────────────────────────────────────
    programs.vscode = {
      enable = true;
    };

    # ── Kitty ────────────────────────────────────────────
    programs.kitty = {
      enable = true;
      settings = {
        # Window
        hide_window_decorations = "yes";
        placement_strategy = "top-left";
        window_padding_width = 4;
        remember_window_size = "yes";
        initial_window_width = 480;
        initial_window_height = 320;
        confirm_os_window_close = 0;

        # Font
        font_family = "JetBrainsMono Nerd Font";
        font_size = 10;
        cursor_blink_interval = 0;

        # Remote control
        allow_remote_control = "yes";

        # Scrollback
        scrollback_lines = 10000;

        # Selection and clipboard
        copy_on_select = "clipboard";
        strip_trailing_spaces = "smart";
        clipboard_control = "write-clipboard write-primary read-clipboard read-primary";

        # URL handling
        url_style = "curly";

        # Opacity
        background_opacity = "0.987";

        # Performance
        repaint_delay = 10;
        input_delay = 5;

        # Bell
        enable_audio_bell = "no";
      };
    };

    # ── XDG base directories ───────────────────────────
    xdg.enable = true;

    # ── GNOME dconf settings ─────────────────────────────
    dconf.settings = {
      "org/gnome/desktop/interface" = {
        color-scheme = "prefer-dark";
        enable-hot-corners = false;
      };
      "org/gnome/desktop/wm/preferences" = {
        button-layout = "appmenu:minimize,maximize,close";
      };
      "org/gnome/shell" = {
        disable-user-extensions = false;
        disabled-extensions = [];
        enabled-extensions = map (ext: ext.extensionUuid) gnomeExtensions;
      };
    };

    # ── Fonts ────────────────────────────────────────────
    fonts.fontconfig.enable = true;

    # ── User packages ────────────────────────────────────
    home.packages = with pkgs; [
      brave

      # Development tools
      python3
      python3Packages.pip
      nodejs
      git
      gcc
      gnumake
      pnpm
      jdk17
      
      # Text editors & IDEs
      vim
      
      # System utilities
      fastfetch
      htop
      tree
      file
      which
      zip
      unzip
      
      # Network tools
      wget
      curl
      
      # Remote Desktop
      remmina
    ] ++ gnomeExtensions;
  };
}
