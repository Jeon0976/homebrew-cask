cask "docnest" do
  version "1.1.1"
  sha256 "ed7a857da0c51e6afe41435e994b373108380c22dac0993de5a140295ba72fe1"

  url "https://download.docnest.net/Docnest-#{version}.dmg"
  name "Docnest"
  desc "Library and viewer for documents made by AI agents"
  homepage "https://docnest.net/"

  livecheck do
    url "https://download.docnest.net/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Docnest.app"

  zap trash: [
    "~/Library/Application Support/Docnest",
    "~/Library/Caches/com.sanmaru.docnest",
    "~/Library/HTTPStorages/com.sanmaru.docnest",
    "~/Library/HTTPStorages/com.sanmaru.docnest.binarycookies",
    "~/Library/Preferences/com.sanmaru.docnest.plist",
    "~/Library/Saved Application State/com.sanmaru.docnest.savedState",
    "~/Library/WebKit/com.sanmaru.docnest",
  ]
end
