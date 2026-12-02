cask "qcaret@beta" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.0-rc2"
  sha256 arm:   "3b620daec1028449aa7122918a634f326cf06eeda598d10b24c32d6bbc93e10b",
         intel: "d2861c4f9998b6bc912288ae8e2bbab52b667e963f2eb99e84ea011dfd39c63e"

  url "https://github.com/ajdailey/qcaret/releases/download/v#{version}/qcaret-#{version}-macos-#{arch}.dmg"
  name "QCaret"
  desc "Cross-platform programmer's text editor for source code, Markdown, XML and JSON"
  homepage "https://github.com/ajdailey/qcaret"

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

  conflicts_with cask: "qcaret"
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
