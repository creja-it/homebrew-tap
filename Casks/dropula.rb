cask "dropula" do
  version "0.1.0"
  sha256 "a8eae3cec8c0f3d293daae720a4caba7fd14c70211974373bd4046294463d105"

  url "https://github.com/creja-it/dropula/releases/download/v#{version}/Dropula-#{version}.zip"
  name "Dropula"
  desc "Floating shelf for files, called by shaking the pointer during a drag"
  homepage "https://github.com/creja-it/dropula"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Dropula.app"

  uninstall quit: "it.creja.dropula"

  zap trash: "~/Library/Application Support/Dropula"
end
