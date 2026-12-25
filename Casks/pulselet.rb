cask "pulselet" do
  version "0.1.6"
  sha256 "2b5a7e6df4a103ffac3f8d6fe478ac1372c26f65ba67ca839c965bcbae55b728"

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
