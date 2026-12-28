#!/bin/zsh
set -euo pipefail

ARCHIVE_NAME="main.tar.gz"
ARCHIVE_URL="https://github.com/AndreasNasman/.config/archive/refs/heads/$ARCHIVE_NAME"
TEMPORARY_DIRECTORY="$(mktemp --directory)"

echo '🔧 Opening Command Line Tools installer dialog (required, e.g., for building Homebrew formulae from source).' && sleep 1
xcode-select --install

echo '📥 Downloading configuration archive.' && sleep 1
curl --fail --location --show-error --silent "$ARCHIVE_URL" --output "$TEMPORARY_DIRECTORY/$ARCHIVE_NAME"

echo '📂 Extracting archive.' && sleep 1
tar --extract --gzip --file "$TEMPORARY_DIRECTORY/$ARCHIVE_NAME" --directory "$TEMPORARY_DIRECTORY" --strip-components 1

# https://github.com/nix-darwin/nix-darwin#prerequisites
# https://lix.systems/install/#on-any-other-linuxmacos-system
echo '📦 Installing Nix using the Lix installer as recommended in the nix-darwin documentation.' && sleep 1
curl -sSf -L https://install.lix.systems/lix | sh -s -- install --no-confirm

echo '💾 Sourcing Nix as instructed in the Nix install output.' && sleep 1
. /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh

# https://github.com/nix-darwin/nix-darwin#step-2-installing-nix-darwin
echo '📦 Installing Nix packages, building, and activating initial system configuration. This step may take a while.' && sleep 1
# URL-encode spaces so Nix parses the path as a valid flake URI.
sudo nix run nix-darwin/master#darwin-rebuild -- switch --flake "path:${TEMPORARY_DIRECTORY// /%20}/nix#haga"

echo '📦 Removing the Nix version added by the Lix installer.' && sleep 1
sudo nix profile remove lix

echo '🧹 Cleaning up temporary directory.' && sleep 1
rm -rf "$TEMPORARY_DIRECTORY"

if xcode-select --print-path &>/dev/null; then
	echo '🔧 Command Line Tools are installed.' && sleep 1
	echo '✅ Done. Start a new terminal session (such as a new tab) to apply the new environment.' && sleep 1
	# 'TODO: Add further instructions.'
else
	echo '🔧 Command Line Tools are not installed yet. Finish the open installer dialog, or run `xcode-select --install` later.' && sleep 1
	# 'TODO: Add further instructions.'
fi
