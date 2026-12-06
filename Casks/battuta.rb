cask "battuta" do
  version "1.4.0"
  sha256 "6f81aabcedccf33d1154ff1316f00a79d8c9b6f7f7581b1d40d56455c00738bd"

  url "https://github.com/vibetuned/battuta/releases/download/v#{version}/battuta_#{version}_universal.dmg"
  name "battuta"
  desc "Local-first MEI score editor"
  homepage "https://battuta.vibetuned.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "battuta.app"

  zap trash: [
    "~/Library/WebKit/com.vibetuned.battuta",
    "~/Library/Caches/com.vibetuned.battuta",
    "~/Library/Saved Application State/com.vibetuned.battuta.savedState",
    "~/Library/WebKit/dev.battuta.editor",
    "~/Library/Caches/dev.battuta.editor",
    "~/Library/Saved Application State/dev.battuta.editor.savedState",
  ]
end
