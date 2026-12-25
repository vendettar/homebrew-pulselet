cask "pulselet" do
  version "0.1.2"
  sha256 "f6c1144c49ed1176eaa75a45b9ce89653926dab4b4cd76f8d7ff0741bff42b65"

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
