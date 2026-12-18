class Speak < Formula
  desc "Terminal and agent automation client for Just Speak to It"
  homepage "https://just-speak-to-it.thinkplay.chatgpt.site"
  version "3.4.0"
  license "MIT"

  livecheck do
    url :stable
    regex(/^mac-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  depends_on macos: :sonoma

  on_macos do
    on_arm do
      url "https://github.com/crmitchelmore/justspeaktoit/releases/download/mac-v#{version}/speak-#{version}-arm64.zip"
      sha256 "2b7ef8d62a2782e5c1f48136d59bc0c0a538dbcdd9750f4865c071500b72be9f"
    end

    on_intel do
      url "https://github.com/crmitchelmore/justspeaktoit/releases/download/mac-v#{version}/speak-#{version}-x86_64.zip"
      sha256 "423d8ed4abeec45caf7d8226b8c8330481ecd0a9422f4580fea3cc37e31f3018"
    end
  end

  def install
    bin.install "speak"
  end

  def caveats
    <<~EOS
      speak talks to the Just Speak to It app over its local automation socket;
      install the app (brew install --cask justspeaktoit) and enable Automation
      in its Settings.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/speak --version")
  end
end
