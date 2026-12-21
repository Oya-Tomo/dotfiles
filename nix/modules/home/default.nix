{ config, pkgs, lib, userConfig, ... }:

{
  imports = [
    ./packages.nix
    ./programs
    ./dotfiles.nix
  ];

  nixpkgs.config = {
    allowUnfree = true;
    nvidia.acceptLicense = true;
  };

  home = {
    inherit (userConfig) username homeDirectory;
    stateVersion = "25.05";
    sessionVariables = {
      GTK_IM_MODULE = "xim";
      XMODIFIERS = "@im=fcitx";
    };
    sessionPath = [ "$HOME/.cargo/bin" ];
  };

  programs.home-manager.enable = true;

  targets.genericLinux.enable = true;

  targets.genericLinux.gpu = {
    enable = true;
    nvidia = {
      enable = true;
      version = "595.99.02";
      sha256 = "sha256-6HR3lYv3YwcFSTJL1a1slI66btIQ5EAFs+/4SUD24ew=";
    };
  };
}
