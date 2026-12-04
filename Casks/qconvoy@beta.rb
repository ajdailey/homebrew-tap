cask "qconvoy@beta" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.0-rc1"
  sha256 arm:   "bee9609bec7d9235e30f35a17c05c86eda2d57e9c0e2c69cfcd3e4b0dad45202",
         intel: "f6f670f303a35e0505ada6d3edbc2b874c46cc00d2d81036e4b8b82a7e8c82ea"

  url "https://github.com/ajdailey/qconvoy/releases/download/v#{version}/qconvoy-#{version}-macos-#{arch}.dmg"
  name "QConvoy"
  desc "Cross-platform file mover for exactly-once, authenticated host-to-host transfers"
  homepage "https://github.com/ajdailey/qconvoy"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-rc\d+)?)$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"]

        match = release["tag_name"]&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end

  conflicts_with cask: "qconvoy"
  depends_on :macos

  app "QConvoy Send.app"
  app "QConvoy Receive.app"
  binary "#{appdir}/QConvoy Send.app/Contents/MacOS/qconvoy"

  zap trash: [
    "~/Library/Application Support/QConvoy",
    "~/Library/Caches/io.github.ajdailey.qconvoy.Send",
    "~/Library/Preferences/io.github.ajdailey.qconvoy.Send.plist",
    "~/Library/Saved Application State/io.github.ajdailey.qconvoy.Send.savedState",
    "~/Library/Caches/io.github.ajdailey.qconvoy.Receive",
    "~/Library/Preferences/io.github.ajdailey.qconvoy.Receive.plist",
    "~/Library/Saved Application State/io.github.ajdailey.qconvoy.Receive.savedState",
  ]
end
