cask "pulselet" do
  version "0.1.5"
  sha256 "d4a656fd60451263561719a465abe2c1f63dfed7b6b206f4181141d8f1c3b7f0"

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
