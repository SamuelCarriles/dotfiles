{
  flake.modules.nixos.shell = { pkgs, ... }: {
    programs.nh = {
      enable = true;
      clean = {
        enable = true;
        dates = "weekly";
        extraArgs = "--keep 3";
      };
      flake = "/home/sack/dotfiles/nixos"; # sets NH_OS_FLAKE variable for you
    };
    environment = {
      systemPackages = with pkgs; [
        bat
      ];
      variables.EDITOR = "nvim";
    };
    programs.yazi.enable = true;

  };
}
