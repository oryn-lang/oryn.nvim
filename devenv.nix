{pkgs, ...}: {
  packages = [
    pkgs.just
    pkgs.lua-language-server
    pkgs.neovim
    pkgs.stylua
  ];
}
