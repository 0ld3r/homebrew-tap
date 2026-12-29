cask "backgroundcheck" do
  version "1.0.0"
  sha256 "744364ad57f55445517f195935ec6c40df8371b9f562652d3331f9ddcf4620cb"

  url "https://github.com/0ld3r/BackgroundCheck/releases/download/v#{version}/BackgroundCheck-#{version}.dmg"
  name "BackgroundCheck"
  desc "Reports new startup items, browser extensions and changed security settings"
  homepage "https://github.com/0ld3r/BackgroundCheck"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "BackgroundCheck.app"

  uninstall quit: "io.github.0ld3r.BackgroundCheck"

  zap trash: [
    "~/Library/Application Support/BackgroundCheck",
    "~/Library/Caches/io.github.0ld3r.BackgroundCheck",
    "~/Library/HTTPStorages/io.github.0ld3r.BackgroundCheck",
    "~/Library/Preferences/io.github.0ld3r.BackgroundCheck.plist",
  ]
end
