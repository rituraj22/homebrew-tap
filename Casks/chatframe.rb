cask "chatframe" do
  version "1.3.3"
  sha256 "9d93a087a0f4311837112a52d2cf1481273d63a182837214fa66d2ee1b698254"

  url "https://github.com/rituraj22/ChatFrame/releases/download/v#{version}/ChatFrame-macOS-arm64.zip"
  name "ChatFrame"
  desc "Ultra-fast, native macOS Twitch chat client built in Swift and AppKit"
  homepage "https://rituraj.xyz/chat"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "ChatFrame.app"

  zap trash: [
    "~/Library/Application Support/ChatFrame",
  ]

  caveats <<~EOS
    ChatFrame is an unsigned open-source build.
    On first launch, clear the macOS quarantine attribute:
      xattr -dr com.apple.quarantine /Applications/ChatFrame.app
  EOS
end
