class Browserbox < Formula
  desc "Remote browser isolation engine (commercial, bring your own license)"
  homepage "https://browserbox.io/go/cat-brew?to=evaluate"
  version "21.1.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/BrowserBox/BrowserBox/releases/download/v21.1.2/browserbox-macos-arm64"
      sha256 "f27f8cc76997f1705842c47b46faba5970f7955135cca905c712e563f4765deb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BrowserBox/BrowserBox/releases/download/v21.1.2/browserbox-linux-arm64"
      sha256 "b4b4b2c17a67e3d124c5306dc04b7f5fa5411525ca095fa17fb5f578f19fa579"
    end
    on_intel do
      url "https://github.com/BrowserBox/BrowserBox/releases/download/v21.1.2/browserbox-linux-x64"
      sha256 "564e80ae7f8b3d50a5021a5ab88404eca47fd0deb44eec2fad7e3ea719e6dbba"
    end
  end

  def install
    binary = Dir["browserbox-*"].first
    bin.install binary => "browserbox"
  end

  def caveats
    <<~EOS
      BrowserBox is commercial software and needs your own license key.
      Get a license or a 7-day evaluation: https://browserbox.io/go/cat-brew?to=evaluate
      Terms: https://dosaygo.com/terms.txt
      License: https://github.com/BrowserBox/BrowserBox/blob/main/LICENSE.md
      Run `browserbox --full-install` once to install OS dependencies, then `browserbox --help`.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/browserbox --version")
  end
end
