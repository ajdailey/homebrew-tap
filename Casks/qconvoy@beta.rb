cask "qconvoy@beta" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.1-rc1"
  sha256 arm:   "8c8a423b35b8c6fc8f4501702d9d15ef4f5c56b7167ca5872b799d65883a58c3",
         intel: "e10ea78636aed80828214510ba20996520964ed8535212aada1b2be8d7a49341"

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
