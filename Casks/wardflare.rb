cask "wardflare" do
  version "1.1.0"
  sha256 "197bf4205a0c5d44aaf5a21e7b78ed4c2d3f0b8c6eceb69298e1f2f682fc5644"

  url "https://github.com/0ld3r/Wardflare/releases/download/v#{version}/Wardflare-#{version}.dmg"
  name "Wardflare"
  desc "Reports new startup items, browser extensions and changed security settings"
  homepage "https://github.com/0ld3r/Wardflare"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Wardflare.app"

  uninstall quit: "io.github.0ld3r.Wardflare"

  zap trash: [
    "~/Library/Application Support/Wardflare",
    "~/Library/Caches/io.github.0ld3r.Wardflare",
    "~/Library/HTTPStorages/io.github.0ld3r.Wardflare",
    "~/Library/Preferences/io.github.0ld3r.Wardflare.plist",
  ]
end
