cask "wardflare" do
  version "1.2.0"
  sha256 "ec7283a71a666b421eb939072b84cea0918b6d8a3bd3403b934182daf41380dc"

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
