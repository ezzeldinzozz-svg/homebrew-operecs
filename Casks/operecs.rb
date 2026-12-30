cask "operecs" do
  arch arm: "-arm64", intel: ""

  version "0.36.5"
  sha256 arm:   "cc385e8980e65e5d9032b6761f7555de6e2394f57cf7ff5a1bf2de28b938f860",
         intel: "fc5b2a37eea346a59a36a8b93c18481e6d8098e3d1a284b9e1de5dc318bd19e6"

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
