cask "qconvoy@beta" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.0-rc2"
  sha256 arm:   "2289a2af751cf49f19eb1582309178845cb764ff00ac78ff7b827ab80634095d",
         intel: "318e53fa705755e10f766d66d032c1698ae53ad2ed9d5201f82b8ecc9da63ec3"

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
