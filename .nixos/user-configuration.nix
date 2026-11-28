{ config, pkgs, ... }:

{
  services.xserver = {
    xkb.layout = "us";
    xkb.variant = "dvorak";
    # right Alt on full-size keyboards is where right Ctrl is on laptop keyboards
    xkb.options = "caps:swapescape,ctrl:ralt_rctrl";
    autoRepeatDelay = 200; # 200 ms
    autoRepeatInterval = 10; # 100 Hz
  };
  console.useXkbConfig = true; # dvorak and ralt_rctrl and swapescape

  services.xserver.desktopManager.gnome.sessionPath = [
    pkgs.gnomeExtensions.just-perfection # TODO does not seem to work
  ];
  services.xserver.desktopManager.gnome.extraGSettingsOverrides = ''
    [org.gnome.desktop.peripherals.keyboard]
    delay=200
    repeat-interval=10
    [org.gnome.desktop.peripherals.mouse]
    speed=1
    accel-profile='flat'
    [org.gnome.desktop.session]
    idle-delay=0
    [org.gnome.desktop.interface]
    color-scheme='prefer-dark'
    [org.gnome.desktop.wm.keybindings]
    switch-applications=[]
    switch-applications-backward=[]
    switch-windows=['<Super>Tab', '<Alt>Tab']
    switch-windows-backward=['<Shift><Super>Tab', '<Shift><Alt>Tab']
    show-desktop=['<Super>d']
    [org.gnome.shell]
    disable-user-extensions=false
    enabled-extensions=['just-perfection-desktop@just-perfection', 'launch-new-instance@gnome-shell-extensions.gcampax.github.com']
    [org.gnome.settings-daemon.plugins.power]
    idle-dim=false
    power-saver-profile-on-low-battery=false
    sleep-inactive-ac-type='nothing'
    sleep-inactive-ac-timeout=0
    sleep-inactive-battery-type='nothing'
    sleep-inactive-battery-timeout=0
    [org.gnome.nautilus.preferences]
    search-filter-time-type='last_modified'
    default-sort-order='mtime'
    default-sort-in-reverse-order='true'
    [org.gnome.desktop.peripherals.touchpad]
    disable-while-typing=false
    [org/gnome/settings-daemon/plugins/media-keys]
    custom-keybindings=['/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/']
    [org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0]
    binding='<Super>t'
    command='kitty'
    name='Terminal'
  '';

  services.syncthing = {
    enable = true;
    user = "blackbot7";
    dataDir = "/home/blackbot7/";
    configDir = "/home/blackbot7/.config/syncthing";
  };
  programs.fish.enable = true;
  programs.fish.promptInit = ''
    any-nix-shell fish --info-right | source
  ''; # make nix-shell use fish
  programs.gnupg.agent = {
    enable = true;
    pinentryPackage = pkgs.pinentry-curses;
    enableSSHSupport = true;
  };
  users.users.blackbot7 = {
    isNormalUser = true;
    description = "Emilien Breton";
    extraGroups = [ "networkmanager" "wheel" "dialout" ];
    shell = pkgs.fish;
    packages = with pkgs; [
      # languages
      python3
      nodejs
      rustup
      clang
      gcc
      ghc
      # terminal
      config.boot.kernelPackages.perf
      vim_configurable # has +clipboard
      appimage-run
      trash-cli
      neofetch
      ripgrep
      radare2
      gnumake
      rlwrap
      screen
      pandoc
      zoxide
      gnupg
      dust
      fish
      acpi
      htop
      eza # exa fork
      pv
      rr
      # graphical
      logisim-evolution
      protonvpn-gui
      obs-studio
      syncthing
      obsidian
      freecad
      gcolor3
      kitty
      totem
      brave
      mpv
      # cura # XXX complains that an upstream dependency is marked as broken
      # libraries
      gnomeExtensions.just-perfection
      llvmPackages_18.clang-tools # clang-format
      nodePackages.prettier
      python311Packages.autopep8
      python311Packages.pip
      any-nix-shell # for nix-shell
      spacenavd # for freecad
      graphviz # for freecad
      xclip # for config.fish
      typst # for Pandoc
    ];
  };

  fonts.packages = with pkgs; [
    nerd-fonts.fira-code
  ];
}
