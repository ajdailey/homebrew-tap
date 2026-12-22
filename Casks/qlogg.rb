cask "qlogg" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.5"
  sha256 arm:   "db379b503bfaf7a3f3328f1389dc0d876ebf38503cdb8148c935ec0276e8b0f8",
         intel: "10f474e6d83b9d568960c35e71b364ccb3508950fea49bc5710218497fb09ac2"

  url "https://github.com/ajdailey/qlogg/releases/download/v#{version}/qlogg-#{version}-macos-#{arch}.dmg"
  name "QLogg"
  desc "Cross-platform desktop viewer and analyzer for large and growing log files"
  homepage "https://github.com/ajdailey/qlogg"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "qlogg@beta"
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
