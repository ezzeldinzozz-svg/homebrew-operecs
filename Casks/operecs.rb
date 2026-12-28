cask "operecs" do
  arch arm: "-arm64", intel: ""

  version "0.33.0"
  sha256 arm:   "c6f4174e3fac0c9efd57ba75b8a4f186b662dda5e9aa1c7789f37c15718a0c3f",
         intel: "63a8e74702704808d7b865b6ca22997f9d1091fba71723509e96fb1ac6c115cb"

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
