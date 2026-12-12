cask "chatframe" do
  version "1.0.0"
  sha256 "7fc15f8f527c1fcd0324664c2323a2b64117d79bf10e3e654dc88f76b3e6fae3"

  url "https://github.com/rituraj22/ChatFrame/releases/download/v#{version}/ChatFrame-macOS-arm64.zip"
  name "ChatFrame"
  desc "Ultra-fast, native macOS Twitch chat client built in Swift and AppKit"
  homepage "https://rituraj.xyz/chat"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "ChatFrame.app"

  zap trash: [
    "~/Library/Application Support/ChatFrame",
  ]
end
