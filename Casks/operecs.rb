cask "operecs" do
  arch arm: "-arm64", intel: ""

  version "0.32.0"
  sha256 arm:   "148edb8569ce65b872c2adaa1f7970d13e754497a75b4355ab03958749f7aeb1",
         intel: "cdc79fdabc2d0d15ca31fc2ada2726b6df0a6d32795ef6342b2648f4642e6d26"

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
