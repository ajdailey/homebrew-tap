cask "qlogg@beta" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.0-rc4"
  sha256 arm:   "2dc3fd8cf4d4afac2e2f8812db044052897eefc84e7bde1d4e0a6dd2f62668a1",
         intel: "08a7c0d7a3606bf7b0b6cf28e7f92f4f5a367027681c8dda3442de9e81dee526"

  url "https://github.com/ajdailey/qlogg/releases/download/v#{version}/qlogg-#{version}-macos-#{arch}.dmg"
  name "QLogg"
  desc "Cross-platform desktop viewer and analyzer for large and growing log files"
  homepage "https://github.com/ajdailey/qlogg"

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

  conflicts_with cask: "qlogg"
  depends_on :macos

  app "QLogg.app"
  binary "#{appdir}/QLogg.app/Contents/Resources/bin/qlogg"

  zap trash: [
    "~/Library/Application Support/QLogg",
    "~/Library/Caches/io.github.ajdailey.qlogg",
    "~/Library/Preferences/io.github.ajdailey.qlogg.plist",
    "~/Library/Saved Application State/io.github.ajdailey.qlogg.savedState",
  ]
end
