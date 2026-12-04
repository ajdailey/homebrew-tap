cask "qcaret" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.0"
  sha256 arm:   "4c219c2745f505ecbe2630062fc984cbea21806dbe17eff0545e1a98f64551a1",
         intel: "0a946b0ab83cadefd192a744b74bebbfea330c943b29682f6d89d0610a1b4223"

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
