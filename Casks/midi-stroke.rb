cask "midi-stroke" do
  version "1.2.0"
  sha256 "c0a813f915334a223e18b15dc6b4590d48178c20734548216a5f739c415ab45b"

  url "https://github.com/vibetuned/midi-stroke/releases/download/v#{version}/Midi.Stroke_#{version}_universal.dmg"
  name "Midi Stroke"
  desc "MIDI training suite for piano, finger drums, saxophone and music theory"
  homepage "https://ms.vibetuned.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Midi Stroke.app"

  zap trash: [
    "~/Library/WebKit/dev.midistroke.app",
    "~/Library/Caches/dev.midistroke.app",
    "~/Library/Saved Application State/dev.midistroke.app.savedState",
  ]
end
