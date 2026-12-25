cask "chouse" do
  version "0.1.0"
  sha256 "3006ccea3aca4b38cd5708a69cdb5c6b7bca1b8f1e031cc4980286fe97498935"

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
