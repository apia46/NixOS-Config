{ configs, pkgs, pkgsUnstable, ... }:

{

  nixpkgs.config.allowUnfree = true;

  home.username = "apia";
  home.homeDirectory = "/home/apia";
  home.stateVersion = "25.11";

  # https://discourse.nixos.org/t/niri-xwayland-satellite-black-steam-window-fix/77107
  nixpkgs.overlays = [
    (final: prev: {
      steam = prev.steam.override {
        extraArgs = "-cef-disable-gpu-compositing";
      };
    })   
  ];

  home.packages = with pkgs; [
    ungoogled-chromium
    _7zz
    gdb
    pkgsUnstable.discord
    github-desktop
    godot
    godot-mono
    wineWow64Packages.stable
    winetricks
    pkgsUnstable.musescore
    obsidian
    libreoffice
    git
    aseprite
    steam
    gh
    fastfetch
    mpv
    steam-run
    kdePackages.filelight
    dotnetCorePackages.dotnet_10.sdk
    btop
    rustup
    ffmpeg
    zoom-us
    fontconfig
    wakatime-cli
    # neovim stuff
    ripgrep
    fd
    gcc
    fzf
    tree-sitter
    jq
    kdePackages.kdenlive
    sqlx-cli
    vscode-css-languageserver
    quick-lint-js
    typescript-language-server
    # window manager stuff
    xwayland-satellite
    cliphist
    wl-clipboard
    fuzzel
    yazi
  ];

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "application/pdf" = "net.waterfox.waterfox.desktop";
    };
  };

  home.file.".icons/default".source = "${pkgs.capitaine-cursors}/share/icons/capitaine-cursors-white";

  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    x11.enable = true;
    package = with pkgs; capitaine-cursors;
    size = 32;
    name = "capitaine-cursors-white";
  };

  programs.kitty = {
    enable = true;
    settings.confirm_os_window_close = 0;
  };

  programs.bash = {
    enable = true;
    shellAliases = {
      rebuild = "${../rebuild.sh}";
      finalise = "${../finalise.sh}";
    };
  };

  xdg.configFile."niri/config.kdl".source = niri/config.kdl;

  home.file.".local/share/godot/export_templates/4.6.3.stable".source = "${pkgs.godot_4-export-templates-bin}/share/godot/export_templates/4.6.3.stable";
  home.file.".local/share/godot/export_templates/4.6.3.stable.mono".source = "${pkgs.godotPackages_4.export-templates-mono-bin}/share/godot/export_templates/4.6.3.stable.mono";
}
