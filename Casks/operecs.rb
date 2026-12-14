cask "operecs" do
  arch arm: "-arm64", intel: ""

  version "0.26.0"
  sha256 arm:   "106e0b00185f6000c117a7ad549d75a0dee0c58073760423d87e72f0a3f0a92d",
         intel: "e42a1116069348a74c2e8a2692de09818459c1191d9e8c75e0c57c1f3be7dd9f"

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
