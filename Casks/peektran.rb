cask "peektran" do
  version "0.7.0"
  sha256 "2ab80a4f7f4012de4ac46a23dc4a752ef0ec79c2fdd628113ab0bc25c18bbe1f"

  url "https://github.com/hdcola/PeekTran/releases/download/v#{version}/PeekTran-#{version}.dmg"
  name "PeekTran"
  desc "Menu-bar translator for screenshots, selected text and copied text"
  homepage "https://github.com/hdcola/PeekTran"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "PeekTran.app"

  # PeekTran is a menu-bar app that is usually running: quit it before removing it.
  uninstall quit: "org.hdcola.peektran"

  zap trash: [
    "~/Library/Application Support/PeekTran",
    "~/Library/Caches/org.hdcola.peektran",
    "~/Library/HTTPStorages/org.hdcola.peektran",
    "~/Library/Preferences/org.hdcola.peektran.plist",
    "~/Library/Saved Application State/org.hdcola.peektran.savedState",
  ]

  caveats <<~EOS
    PeekTran #{version} is signed with a self-signed certificate and is not
    notarized, so macOS will not open it until you allow it once. Either:

      xattr -dr com.apple.quarantine /Applications/PeekTran.app

    or open PeekTran once, then System Settings > Privacy & Security >
    "PeekTran was blocked" > Open Anyway.

    PeekTran then asks for Screen Recording, Accessibility and Input
    Monitoring. The local translation model (Tencent Hy-MT3, Apache-2.0) is
    not included; download it from Settings > Model Library.

    Full steps: https://github.com/hdcola/PeekTran/blob/main/Docs/INSTALL.md
  EOS
end
