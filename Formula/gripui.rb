class Gripui < Formula
  desc "Browser automation for agents, including remote BrowserBox on your server"
  homepage "https://gripui.com/go/pkg-brew-gripui?to=pricing"
  version "6.5.3"

  on_macos do
    on_arm do
      url "https://github.com/DO-SAY-GO/gripui/releases/download/v6.5.3/gripui-macos-arm64.zip"
      sha256 "3fb6c4d951e4f95788723fe9e250c2934fe12438507bc33e7629b7dc2b7ed438"
    end
    on_intel do
      url "https://github.com/DO-SAY-GO/gripui/releases/download/v6.5.3/gripui-macos-x64.zip"
      sha256 "b8659ff77395626bfa9d3ca865869fb995670b72b9bd8f876c07a52e205e2a8e"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/DO-SAY-GO/gripui/releases/download/v6.5.3/gripui-linux-x64.tar.gz"
      sha256 "5cdd46a33970474b535ab6f281f91b9f026d9846b6921482c3852960ac62aa89"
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
