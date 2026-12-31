# Homebrew cask for Ideas Rail. It lives in the tap dhamija/ideas-rail (repo dhamija/homebrew-ideas-rail);
# npm run release (scripts/release.mjs) rewrites version and sha256 and copies this file there.
#   brew tap dhamija/ideas-rail
#   brew trust --tap dhamija/ideas-rail      # Homebrew 6 and later load a third-party tap only once trusted
#   brew install ideas-rail                  # then open Ideas Rail from Spotlight, the Dock or Launchpad
# Update: brew update && brew upgrade ideas-rail (or: ideas-rail update, which also quits and reopens the app).
# The app, "Ideas Rail.app", goes in /Applications (#68, scripts/app.mjs); the `ideas-rail` command is linked from
# inside it. Releases up to 0.1.8 set Electron up on the first run instead; the app removes what they left
# (src/main/retire.ts).
cask "ideas-rail" do
  version "0.1.149"
  sha256 "b3f21254e20e5c70eac49ca31353ef7313e8c84158f33d580a8c59d8e3183ff8"

  # The release is public; the code repository is private.
  url "https://github.com/dhamija/ideas-rail-releases/releases/download/v#{version}/ideas-rail-#{version}-arm64.zip"
  name "Ideas Rail"
  desc "Control room for Claude Code and Codex"
  homepage "https://github.com/dhamija/ideas-rail-releases"

  depends_on arch: :arm64

  app "Ideas Rail.app"
  binary "#{appdir}/Ideas Rail.app/Contents/Resources/app/bin/ideas-rail"

  # A release not yet signed with Developer ID and notarized would be refused by Gatekeeper; on a notarized one this
  # changes nothing.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Ideas Rail.app"]
  end

  zap trash: [
    "~/.ideas-rail/app",
    "~/Applications/Ideas Rail.app",
  ]

  caveats <<~EOS
    Ideas Rail shows the Claude Code and Codex sessions on this Mac: install and log in to them first.
  EOS
end
