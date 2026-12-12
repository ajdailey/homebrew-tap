cask "qconvoy@beta" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.0"
  sha256 arm:   "41a6c667193810741388918b85206d9f6dc40e4fcb1a8fe71875c496461b2293",
         intel: "8d11a9f8dad962004bf6dbc3b8a915c67ac8ba31a8980613434895f13e28aac7"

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
