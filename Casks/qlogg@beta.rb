cask "qlogg@beta" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.0"
  sha256 arm:   "543a9bc5827296083593761ae0f5f21a5029307c56bc1f00972680e96f383966",
         intel: "d24dc3405587fdc2422861dca40eed82a95bc7029c74c3b6c73504b6d9bba960"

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
