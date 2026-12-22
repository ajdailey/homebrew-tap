cask "qconvoy@beta" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.1-rc2"
  sha256 arm:   "64d4ff0a3c34f358281f0c941180e7b69b80de7974ad8b0e78d1f2eaf04d9549",
         intel: "a421e5ec33b211cad049a1330906771b3eddef463d1c71d997d012bb6397c655"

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
