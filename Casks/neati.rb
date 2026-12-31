cask "neati" do
  version "0.3.171"
  sha256 "68804011dc5e00f746f1bcd47801c8ac31ff7309e0b43670b2fa6ccb3aa0eb99"

  url "https://github.com/jaeyoung0509/neati/releases/download/v#{version}/neati-macos-arm64.dmg"
  name "neati"
  desc "Developer storage cleaner with process, port and AI usage views"
  homepage "https://github.com/jaeyoung0509/neati"

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "neati.app"
  binary "#{appdir}/neati.app/Contents/MacOS/Neati", target: "neati"

  # `uninstall` also runs on every upgrade. Removing the login agent there
  # silently turned "Open at login" off after each `brew upgrade`, so only
  # quit the app here; `--zap` removes the agent with the rest of neati's data.
  uninstall quit: "com.neati.desktop"

  zap launchctl: "com.neati.desktop.login",
      trash:     [
        "~/Library/Application Support/com.neati.desktop",
        "~/Library/Caches/com.neati.desktop",
        "~/Library/LaunchAgents/com.neati.desktop.login.plist",
        "~/Library/Logs/com.neati.desktop",
        "~/Library/Logs/Neati",
        "~/Library/Preferences/com.neati.desktop.plist",
        "~/Library/Saved Application State/com.neati.desktop.savedState",
        "~/Library/WebKit/com.neati.desktop",
      ]

  caveats <<~EOS
    neati is a public beta and is not notarized with an Apple Developer ID.
    macOS blocks the first launch. To open it:

      1. Open neati once and dismiss the warning.
      2. Go to System Settings > Privacy & Security and choose "Open Anyway".

    Open the app once before running the `neati` command, so macOS has
    already approved it. The command is the app itself (`neati help`).
    To let Claude Code or Codex use it safely: `neati skill install`.

    "Open at login" survives upgrades. After `brew uninstall --cask neati`
    without `--zap`, turn it off in neati first or remove
    ~/Library/LaunchAgents/com.neati.desktop.login.plist.

    Verify the download first if you prefer:
      gh attestation verify "$(brew --cache)"/downloads/*neati-macos-arm64.dmg --repo jaeyoung0509/neati
  EOS
end


