{
  flake.modules.nixos.apps = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      chromium
      obsidian
      telegram-desktop
      proton-vpn
      bitwarden-desktop
      localsend
      onlyoffice-desktopeditors
      ardour
      inkscape
    ];
  };
}
