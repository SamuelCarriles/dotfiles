{
  flake.modules.nixos.neovim = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      neovim

      # Formatters
      stylua
      nixfmt
      typstyle

      # LSPs
      nil
      lua-language-server
      clojure-lsp
      tinymist

      # Tools
      tree-sitter

    ];
  };
}
