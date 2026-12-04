cask "qlogg@beta" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.0-rc10"
  sha256 arm:   "34eb8bec806c5863c1f3156f423910ccbed42d5d945238073fa48bb2c71f3a1e",
         intel: "29441e434b988c82ba6cb6367a0050a56a1a2fa923a808ae4e7c1e15c6769b08"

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
