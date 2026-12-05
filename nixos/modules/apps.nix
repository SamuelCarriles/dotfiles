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
      programs.thunderbird.enable = true;
      environment.systemPackages = with pkgs; [
        chromium
        obsidian
        telegram-desktop
        unstable.proton-vpn
        bitwarden-desktop
        localsend
        onlyoffice-desktopeditors
        ardour
        inkscape
      ];
    };
}
