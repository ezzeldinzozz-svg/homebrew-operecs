cask "operecs" do
  arch arm: "-arm64", intel: ""

  version "0.26.1"
  sha256 arm:   "ed462903ecb6c1549a2e73a9457a32c900019af4106b8530de936808931ffd78",
         intel: "51f1fe2d1056a56001a39bdf8122b656f231bbf59ef3647b7c8f26b9da7275cb"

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
