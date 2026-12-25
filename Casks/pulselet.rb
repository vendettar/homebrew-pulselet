cask "pulselet" do
  version "0.1.0"
  sha256 "260b0e064d1a42b75e8987aef7748b5bf382ba769cee724d98910313c3fb8c87"

  url "https://github.com/vendettar/pulselet/releases/download/v#{version}/Pulselet-arm64.zip"
  name "Pulselet"
  desc "Menu bar resource monitor with live usage trends"
  homepage "https://github.com/vendettar/pulselet"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Pulselet.app"

  uninstall quit: "io.github.vendettar.Pulselet"

  zap trash: "~/Library/Preferences/io.github.vendettar.Pulselet.plist"
end
