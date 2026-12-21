cask "operecs" do
  arch arm: "-arm64", intel: ""

  version "0.28.0"
  sha256 arm:   "f0e2aa5655212eaa6b410f1607752d100c8a67f4e74595ad94c7d7835ebd9e6c",
         intel: "9d1cbf8ef4dbe86bf4acb276e2322ca0a6150ccc0f52eef3b5bf710ae17b867f"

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
