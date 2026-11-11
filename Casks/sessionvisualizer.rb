cask "sessionvisualizer" do
  version "0.1.0"
  sha256 "0aa6d307849eece2a64d4ba9ccf04495e298ada4fb8affef8def2cb2cff6680b"

  url "https://github.com/juan7732/claude-code-session-visualizer/releases/download/v#{version}/SessionVisualizer-#{version}.zip"
  name "SessionVisualizer"
  desc "Keeps every Claude Code session and shows what happened in it"
  homepage "https://github.com/juan7732/claude-code-session-visualizer"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  # Search by meaning runs llama-server; skit finds Homebrew's.
  depends_on formula: "llama.cpp"
  depends_on macos: :sonoma

  app "SessionVisualizer.app"
  # The engine as a command-line tool: the one inside the app, so the two always match.
  binary "#{appdir}/SessionVisualizer.app/Contents/Helpers/skit"

  # The archiver is a launchd agent the app installs on its first run.
  uninstall launchctl: "dev.sessionkit.skit",
            quit:      "dev.sessionkit.SessionVisualizer"

  # ~/.sessionkit is the archive: every session the app kept.
  zap trash: [
    "~/.sessionkit",
    "~/Library/Preferences/dev.sessionkit.SessionVisualizer.plist",
    "~/Library/Saved Application State/dev.sessionkit.SessionVisualizer.savedState",
  ]

  caveats <<~EOS
    Open SessionVisualizer once: its first run says what it reads and keeps,
    and starts the archiver when you press the button.

    Uninstalling keeps the archive in ~/.sessionkit. `brew uninstall --zap`
    deletes it, and with it every session that was kept.
  EOS
end
