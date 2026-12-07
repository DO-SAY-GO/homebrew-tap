class Gripui < Formula
  desc "Browser automation for agents, including remote BrowserBox on your server"
  homepage "https://gripui.com/go/pkg-brew-gripui?to=pricing"
  version "6.5.2"

  on_macos do
    on_arm do
      url "https://github.com/DO-SAY-GO/gripui/releases/download/v6.5.2/gripui-macos-arm64.zip"
      sha256 "2c48b5c02be871c19bd9645ca7a7147d61dbcf0cbd020b4389fae1a4e2d48c0f"
    end
    on_intel do
      url "https://github.com/DO-SAY-GO/gripui/releases/download/v6.5.2/gripui-macos-x64.zip"
      sha256 "f23fb0faa0777d50e0c346731f5d993147cf3a2b9ea4a5599fdfcb7f7a507431"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/DO-SAY-GO/gripui/releases/download/v6.5.2/gripui-linux-x64.tar.gz"
      sha256 "49e700962cb0e44de2a5d06bed061f2a4762b17c39093b80f9234d0e01de1412"
    end
  end

  def install
    bin.install "gripui"
  end

  def caveats
    <<~EOS
      For a remote, isolated browser for your agent on your own server, evaluate BrowserBox: https://browserbox.io/go/grip-brew-20261204?to=evaluate. Connect using `gripui connect browserbox '<login-link>' --engine`.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gripui --version")
  end
end
