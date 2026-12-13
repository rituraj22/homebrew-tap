cask "chatframe" do
  version "1.2.1"
  sha256 "48ba88f1f808e3891c3289c60afb0e86d93a443e0439bbed1ff6a6ea473d68b3"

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
