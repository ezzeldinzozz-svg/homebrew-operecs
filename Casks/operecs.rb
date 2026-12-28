cask "operecs" do
  arch arm: "-arm64", intel: ""

  version "0.36.0"
  sha256 arm:   "e5163269fb8b7873ba201625119a7047f996b77dcd74e0e68a0375a4a374a8bf",
         intel: "4d88dfdc30742cb09d129f3fdd4fa75e06c363670f5019d914b8884d393edd26"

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
