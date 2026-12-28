# Configuration derived from:
# https://nix-community.github.io/home-manager/nix-flakes/nix-darwin.html
# `nix shell nixpkgs#home-manager --command home-manager init`
# https://github.com/nix-community/home-manager/blob/3162f22b2dec3fb49ae04d8b03f50a3cc251f086/home-manager/home-manager#L349
{
  inputs,
  user,
  ...
}:
{
  imports = [
    inputs.home-manager.darwinModules.home-manager
  ];

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;

    users.${user} = { config, pkgs, ... }: {
      home = {
        packages = [
          pkgs.delta
          pkgs.nixfmt
          pkgs.vim
        ];

        stateVersion = "26.05";
      };
    };
  };
}
