# Rendered by scripts/render-homebrew.sh from packaging/homebrew/ in prsloan/AthenaPatchProject.
# Edit the template there, not the copy in the tap.
class AthenaPatch < Formula
  desc "Headless patching interface and CLI for Windows games on Apple Silicon"
  homepage "https://github.com/prsloan/AthenaPatchProject"
  url "https://github.com/prsloan/AthenaPatchProject/releases/download/v0.3.0/athena-patch-v0.3.0-macos.tar.gz"
  sha256 "5f8b6e217b2c2499603d43e70348d14f41f8c499f76f7f1ed7f803941051b405"
  license "GPL-3.0-or-later"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    # The release tarball holds a Developer ID signed, notarized binary; nothing is compiled here.
    bin.install "bin/athena-patch"
    pkgshare.install "share/athena-patch/games"
  end

  def caveats
    <<~EOS
      Athena Patch needs CrossOver and NotProton 1.3.0 or newer.

      Quick start:
        athena-patch doctor              # Check what is installed and what is missing
        athena-patch install-hook        # Register Athena Patch's NotProton plugin
        athena-patch status --all        # List detected Steam games and their ids
        athena-patch apply <game-id>     # Download and apply a game's fix
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/athena-patch --version")
  end
end
