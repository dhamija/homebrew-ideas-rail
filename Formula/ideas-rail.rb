# Homebrew formula for Ideas Rail. It lives in the tap dhamija/ideas-rail (repo dhamija/homebrew-ideas-rail);
# npm run release (scripts/release.mjs) rewrites url and sha256 and copies this file there.
#   brew tap dhamija/ideas-rail
#   brew trust --tap dhamija/ideas-rail      # Homebrew 6 and later load a third-party tap only once trusted
#   brew install ideas-rail
#   ideas-rail                               # the first run finishes the setup, about a minute
# Update: brew update && brew upgrade ideas-rail (or: ideas-rail update); the next launch takes the new version.
class IdeasRail < Formula
  desc "Control room for Claude Code and Codex"
  homepage "https://github.com/dhamija/ideas-rail-releases"
  # The release tarball is public; the code repository is private. The version is read from the url.
  url "https://github.com/dhamija/ideas-rail-releases/releases/download/v0.1.0/ideas-rail-0.1.0.tar.gz"
  sha256 "22dcdc481ceb82041d574d24c2190707434027263d76e680bed106c358531018"
  license "MIT"

  depends_on :macos
  depends_on "node"

  def install
    # Only the release's own files go here. Electron and node-pty are installed by the first run, in
    # ~/.ideas-rail/app: Homebrew rewrites every binary in its folder, and Electron's can't take that.
    libexec.install Dir["*"]
    (bin/"ideas-rail").write_env_script libexec/"bin/ideas-rail", PATH: "#{formula_opt_bin("node")}:$PATH"
  end

  def caveats
    <<~EOS
      Run `ideas-rail` once to finish (about a minute): it sets up ~/.ideas-rail/app, downloads Electron there and
      adds Ideas Rail to ~/Applications, so Spotlight finds it. Homebrew can't write there itself.
      Ideas Rail shows the Claude Code and Codex sessions on this Mac: install and log in to them first.
      Later: `brew update && brew upgrade ideas-rail`, or `ideas-rail update`.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ideas-rail --version")
  end
end
