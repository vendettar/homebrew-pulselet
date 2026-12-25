cask "pulselet" do
  version "0.1.3"
  sha256 "4bf83e1045e717797aa72cf5fba4b1210b233f5b26abe1e27eeec343ec402d4d"

  url "https://github.com/vendettar/pulselet/releases/download/v#{version}/Pulselet-arm64.zip"
  name "Pulselet"
  desc "Menu bar resource monitor with live usage trends"
  homepage "https://github.com/vendettar/pulselet"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Pulselet.app"

  uninstall quit: "io.github.vendettar.Pulselet"

  zap trash: "~/Library/Preferences/io.github.vendettar.Pulselet.plist"
end
