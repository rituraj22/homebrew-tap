cask "chatframe" do
  version "1.3.4"
  sha256 "b51d69bdfca7e518a99c8955af4618e4d79c49ee52d44fb13a3b277878d9f3fe"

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
