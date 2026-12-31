cask "drainula" do
  version "0.1.1"
  sha256 "f0b73fbfd03bb0a19f2d9b0916eb3b1319464dd8825b7e17cb292c7934776839"

  url "https://github.com/creja-it/drainula/releases/download/v#{version}/Drainula-#{version}.zip"
  name "Drainula"
  desc "Frees disk and memory on Macs where coding agents work"
  homepage "https://github.com/creja-it/drainula"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Drainula.app"
  binary "#{appdir}/Drainula.app/Contents/MacOS/drainula"

  uninstall quit: "it.creja.drainula"

  zap trash: [
    "~/.config/drainula",
    "~/Library/Application Support/Drainula",
  ]
end
