# Homebrew cask for Ideas Rail. It lives in the tap dhamija/ideas-rail (repo dhamija/homebrew-ideas-rail);
# npm run release (scripts/release.mjs) rewrites version and sha256 and copies this file there.
#   brew tap dhamija/ideas-rail
#   brew trust --tap dhamija/ideas-rail      # Homebrew 6 and later load a third-party tap only once trusted
#   brew install ideas-rail
#   ideas-rail                               # the first run finishes the setup, about a minute
# Update: brew update && brew upgrade ideas-rail (or: ideas-rail update); the next launch takes the new version.
# A cask, not a formula: a formula with no bottle goes through Homebrew's build step (and its build-tools check),
# which failed on two Macs for 0.1.0; a cask only downloads the files and links the command. Nothing is compiled.
cask "ideas-rail" do
  version "0.1.3"
  sha256 "f6a5483a792e90cb10af2468aadc0086058cd524d44fe9431d7f86d1080c41ed"

  # The release tarball is public; the code repository is private.
  url "https://github.com/dhamija/ideas-rail-releases/releases/download/v#{version}/ideas-rail-#{version}.tar.gz"
  name "Ideas Rail"
  desc "Control room for Claude Code and Codex"
  homepage "https://github.com/dhamija/ideas-rail-releases"

  depends_on formula: "node"

  # Electron and node-pty are installed by the first run, in ~/.ideas-rail/app, with Homebrew's Node.
  binary "bin/ideas-rail"

  caveats <<~EOS
    Run `ideas-rail` once to finish (about a minute): it sets up ~/.ideas-rail/app, downloads Electron there and
    adds Ideas Rail to ~/Applications, so Spotlight finds it.
    Ideas Rail shows the Claude Code and Codex sessions on this Mac: install and log in to them first.
    Later: `brew update && brew upgrade ideas-rail`, or `ideas-rail update`.
  EOS
end
