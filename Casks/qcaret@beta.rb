cask "qcaret@beta" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.1"
  sha256 arm:   "5ef27e1b942c5fa399b62a9be1076e24a68292190eec8983639283af71b4e1be",
         intel: "7f93f82bab9dd0a4dd86533840ef8b16a3fdc57f34dd37e4dd90c5897606f2c8"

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
