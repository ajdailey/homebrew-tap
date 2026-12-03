cask "qlogg@beta" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.0-rc9"
  sha256 arm:   "f16a94d2425891ffa767c0202af9795bc75002d9e42731facd12eff90f647c8f",
         intel: "b97450fffc9dd34312a3d245120120b5625d53228c4a197fdd2a7a81dab863af"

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
