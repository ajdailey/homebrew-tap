cask "qcaret@beta" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.0-rc4"
  sha256 arm:   "50e017612c13a6d7863d56f18c00c3ef1516bd69d7d7cbf180a0919896a15385",
         intel: "4404cf9eb7b32802a5dd84ab515ce49e911a170c9ec525ef6f7c0686346f5ca9"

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
