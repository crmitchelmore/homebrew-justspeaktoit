cask "justspeaktoit" do
  arch arm: "arm64", intel: "universal"

  version "3.4.0"
  sha256 arm:   "718c42e7bf3f0dbf89e3cef1d651f4f9468ffcc4f2f778b2bc83daaa68cf1955",
         intel: "9c6fafcae5f5a2c4660e3136890d7909e2e49d83b90c36a4d3ba852239561f8b"

  url "https://github.com/crmitchelmore/justspeaktoit/releases/download/mac-v#{version}/JustSpeakToIt-#{arch}.dmg"
  name "Just Speak to It"
  desc "Voice transcription with on-device or cloud processing"
  homepage "https://just-speak-to-it.thinkplay.chatgpt.site/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma
  depends_on formula: "crmitchelmore/justspeaktoit/speak"

  app "JustSpeakToIt.app"

  zap trash: [
    "~/Library/Application Support/SpeakApp",
    "~/Library/Caches/com.justspeaktoit.mac",
    "~/Library/Preferences/com.justspeaktoit.mac.plist",
  ]
end
