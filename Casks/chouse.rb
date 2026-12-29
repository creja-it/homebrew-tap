cask "chouse" do
  version "0.3.1"
  sha256 "1ab72a49e3d63be38fff536af0b9ab7201d978d4fd4a22c4a7f57d03af82b834"

  url "https://github.com/creja-it/chouse/releases/download/v#{version}/Chouse-#{version}.zip"
  name "Chouse"
  desc "Gestures, an action ring and separate scrolling for MX Master mice"
  homepage "https://github.com/creja-it/chouse"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Chouse.app"
  command_wrapper "chouse", executable: "#{appdir}/Chouse.app/Contents/MacOS/chouse"

  uninstall launchctl: "it.creja.chouse"

  zap trash: [
    "~/.agents/skills/chouse",
    "~/.claude/skills/chouse",
    "~/.config/chouse",
    "~/Library/LaunchAgents/it.creja.chouse.plist",
    "~/Library/Logs/chouse.log",
  ]

  caveats <<~EOS
    Open Chouse once: it then starts at every login.
    Allow it in System Settings > Privacy & Security > Accessibility.
    Quit Logi Options+, LinearMouse or Mouser first: they would act on the same mouse.
  EOS
end
