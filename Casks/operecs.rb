cask "operecs" do
  arch arm: "-arm64", intel: ""

  version "0.35.0"
  sha256 arm:   "a56aba1068655328a8f38dcb2c65450dd00b79756e5c225048075a506d4e5b20",
         intel: "72b85865b59c5ec412858328dca20246729ef81bf629226ea4bf13818872f685"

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
