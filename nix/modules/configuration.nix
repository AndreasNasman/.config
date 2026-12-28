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
  nix = {
    package = pkgs.lix;
    settings.experimental-features = "nix-command flakes";
  };

  system = {
    configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;
    # Necessary for using Homebrew (as root).
    primaryUser = "andreas";
    stateVersion = 7;
  };

  nixpkgs.hostPlatform = "aarch64-darwin";

  # Necessary for using Home Manager.
  users.users.${user}.home = "/Users/${user}";

  homebrew = {
    enable = true;
    casks = [
      "raycast"
    ];
    onActivation = {
      autoUpdate = true;
      cleanup = "zap";
      extraEnv.HOMEBREW_NO_ASK = "1";
      upgrade = true;
    };
  };
}
