cask "qcaret" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.3"
  sha256 arm:   "62831c8709556e498f1f3f4dff8427fad936e603bfe495c3fbdd3cc7fe2fdfc3",
         intel: "a86603102ac4e8adea64460b250f7b44db11e90c835a2576e8a1359789eb49ec"

  url "https://github.com/ajdailey/qcaret/releases/download/v#{version}/qcaret-#{version}-macos-#{arch}.dmg"
  name "QCaret"
  desc "Cross-platform programmer's text editor for source code, Markdown, XML and JSON"
  homepage "https://github.com/ajdailey/qcaret"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "qcaret@beta"
  depends_on :macos

  app "QCaret.app"
  binary "#{appdir}/QCaret.app/Contents/Resources/bin/qcaret"

  zap trash: [
    "~/Library/Application Support/QCaret",
    "~/Library/Caches/io.github.ajdailey.qcaret",
    "~/Library/Preferences/io.github.ajdailey.qcaret.plist",
    "~/Library/Saved Application State/io.github.ajdailey.qcaret.savedState",
  ]
end
