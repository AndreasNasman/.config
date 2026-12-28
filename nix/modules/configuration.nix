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
  # List packages installed in system profile. To search by name, run:
  # $ nix-env -qaP | grep wget
  environment.systemPackages = [
  ];

  nix = {
    package = pkgs.lix;
    # Necessary for using flakes on this system.
    settings.experimental-features = "nix-command flakes";
  };

  # Enable alternative shell support in nix-darwin.
  # programs.fish.enable = true;

  system = {
    # Set Git commit hash for darwin-version.
    configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;
    # Necessary for using Homebrew (as root).
    primaryUser = "andreas";
    # Used for backwards compatibility, please read the changelog before changing.
    # $ darwin-rebuild changelog
    stateVersion = 7;
  };

  # The platform the configuration will be used on.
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
