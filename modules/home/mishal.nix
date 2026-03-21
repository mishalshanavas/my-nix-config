# Home Manager configuration for mishal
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
        nixrebuild = "sudo nixos-rebuild switch --fallback --flake /etc/nixos#nixos";
        nixtest = "sudo nixos-rebuild test --fallback --flake /etc/nixos#nixos";
        nixupgrade = "sudo nixos-rebuild switch --fallback --flake /etc/nixos#nixos --upgrade";
      };
    };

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

    programs.vscode.enable = true;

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

      # Wayland utilities (GNOME-compatible)
      wl-clipboard
      brightnessctl
      udiskie
      grim
      jq
      ffmpeg
      imagemagick
      libnotify
      kitty
      nautilus
    ];
  };
}
