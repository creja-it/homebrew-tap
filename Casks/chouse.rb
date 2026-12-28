cask "chouse" do
  version "0.2.0"
  sha256 "e18a121313301693f19af9feb131ce23055de101617bef8e928190afee534077"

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
