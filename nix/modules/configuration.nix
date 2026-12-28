# Configuration derived from:
# `nix flake init --template nix-darwin/master`
# https://github.com/nix-darwin/nix-darwin/blob/2f904fcb274fc2a2e3b297779c995e099ec3375e/modules/examples/flake/flake.nix
{
  inputs,
  pkgs,
  user,
  ...
}:
{
  homebrew = {
    casks = [
      "raycast"
    ];

    enable = true;

    onActivation = {
      autoUpdate = true;
      cleanup = "zap";
      extraEnv.HOMEBREW_NO_ASK = "1";
      upgrade = true;
    };
  };

  nix = {
    package = pkgs.lix;
    settings.experimental-features = "nix-command flakes";
  };

  nixpkgs.hostPlatform = "aarch64-darwin";

  system = {
    configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;
    # Necessary for using Homebrew (as root).
    primaryUser = "andreas";
    stateVersion = 7;
  };

  # Necessary for using Home Manager.
  users.users.${user}.home = "/Users/${user}";
}
