# Rendered by scripts/render-homebrew.sh from packaging/homebrew/ in prsloan/AthenaPatchProject.
# Edit the template there, not the copy in the tap.
class AthenaPatch < Formula
  desc "Headless patching interface and CLI for Windows games on Apple Silicon"
  homepage "https://github.com/prsloan/AthenaPatchProject"
  url "https://github.com/prsloan/AthenaPatchProject/releases/download/v0.2.2/athena-patch-v0.2.2-macos.tar.gz"
  sha256 "817410634f0118d0cea8356c99abfe4f75a9cadbd97a528d9ba826132ad48514"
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
