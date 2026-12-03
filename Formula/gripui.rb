class Gripui < Formula
  desc "Command-line browser automation for agents and people"
  homepage "https://gripui.com/go/pkg-brew-grip?to=pricing"

  on_macos do
    on_arm do
      url "https://github.com/DO-SAY-GO/gripui/releases/download/v6.5.1/gripui-macos-arm64.zip"
      sha256 "410d283b3356738cc4882d8d07a7d527157bf098b52321300e8f287357271fdb"
    end
    on_intel do
      url "https://github.com/DO-SAY-GO/gripui/releases/download/v6.5.1/gripui-macos-x64.zip"
      sha256 "0d266ecddf23c7bc4d2f46198cec472741d4567dba4085ff97c260925217bd76"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/DO-SAY-GO/gripui/releases/download/v6.5.1/gripui-linux-x64.tar.gz"
      sha256 "7b2a3bf3195ff18df8c629addb9f08dbcbe052ddfdaf8614b79cc016bc7d9e22"
    end
  end

  def install
    bin.install "gripui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gripui --version")
  end
end
