cask "operecs" do
  arch arm: "-arm64", intel: ""

  version "0.24.0"
  sha256 arm:   "dda4b0729aeaf1b59498bd1759425f9afec05893c8bdf6e0cb40bc8c1bb9bd4e",
         intel: "894d89dad9306b02a0a416c1ca2803f37c969f0571658225dd019448513d3061"

  url "https://github.com/ezzeldinzozz-svg/operecs-browser/releases/download/v#{version}/Operecs-#{version}#{arch}.dmg"
  name "Operecs"
  desc "Private, fast web browser built on Chromium"
  homepage "https://github.com/ezzeldinzozz-svg/operecs-browser"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Operecs.app"

  zap trash: [
    "~/Library/Application Support/Browser",
    "~/Library/Caches/Browser",
    "~/Library/Preferences/com.ezzeddinmagdy.browser.plist",
    "~/Library/Saved Application State/com.ezzeddinmagdy.browser.savedState",
  ]
end
