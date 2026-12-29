cask "backgroundcheck" do
  version "0.1.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/0ld3r/BackgroundCheck/releases/download/v#{version}/BackgroundCheck-#{version}.zip"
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
    "~/Library/Preferences/io.github.0ld3r.BackgroundCheck.plist",
  ]
end
