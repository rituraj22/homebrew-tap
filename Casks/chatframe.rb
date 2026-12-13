cask "chatframe" do
  version "1.2.0"
  sha256 "c1f0f1550ba2aab29143fcb44ac5c29a4bd18f3f9dd7da6db6670d7eb4e32757"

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
