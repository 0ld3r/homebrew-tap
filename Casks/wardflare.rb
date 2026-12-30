cask "wardflare" do
  version "1.3.0"
  sha256 "c212e4924306fa2d68b8e33566c24af3cc3ecfd3712007f16eab8da085dc821e"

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
