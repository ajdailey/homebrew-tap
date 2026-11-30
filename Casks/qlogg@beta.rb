cask "qlogg@beta" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.0-rc1"
  sha256 arm:   "a2ba34d7710291bb77ca3b7aad47a10a03c6d29097e80d814bc96cfea10bc7e8",
         intel: "99bb1c1e8763c013e09b6b6e041cd21bd4a7f979d5eaf42663692c00a2132921"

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

  # Started through a symlink, the launcher has no bundle identity; the shim runs it from the app.
  shim = "#{staged_path}/qlogg.wrapper.sh"
  app "QLogg.app"
  binary shim, target: "qlogg"

  preflight do
    File.write shim, <<~SH
      #!/bin/sh
      exec "#{appdir}/QLogg.app/Contents/MacOS/QLogg" "$@"
    SH
  end

  zap trash: [
    "~/Library/Application Support/QLogg",
    "~/Library/Caches/io.github.ajdailey.qlogg",
    "~/Library/Preferences/io.github.ajdailey.qlogg.plist",
    "~/Library/Saved Application State/io.github.ajdailey.qlogg.savedState",
  ]
end
