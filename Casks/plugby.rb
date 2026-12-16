cask "plugby" do
  version "0.1.0"
  sha256 "90a3acaa8b2acc487b06195f66b364ce5904d5eb38c1d1ff78cd0cee0671ce39"

  url "https://github.com/afterthougt/PlugBy/releases/download/v#{version}/PlugBy.zip"
  name "PlugBy"
  desc "Know when to plug in — time until your MacBook hits 20/10/5%"
  homepage "https://github.com/afterthougt/PlugBy"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "PlugBy.app"

  zap trash: "~/Library/Preferences/com.afterthougt.plugby.plist"

  caveats <<~EOS
    PlugBy is currently ad-hoc signed (not notarized with a Developer ID).
    To avoid macOS Gatekeeper blocking the app on first launch, install with:
      brew install --cask --no-quarantine afterthougt/tap/plugby

    If you already installed it without --no-quarantine, run:
      xattr -dr com.apple.quarantine /Applications/PlugBy.app
  EOS
end
