{ inputs, ... }: {
  flake.modules.nixos.apps =
    { pkgs, ... }:
    let
      unstable = import inputs.nixpkgs-unstable {
        system = pkgs.stdenv.hostPlatform.system;
        config.allowUnfree = true;
      };
    in
    {
      environment.systemPackages = with pkgs; [
        chromium
        obsidian
        telegram-desktop
        unstable.proton-vpn
        unstable.bitwarden-desktop
        localsend
        onlyoffice-desktopeditors
        ardour
        inkscape
      ];
    };
}
