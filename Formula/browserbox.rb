class Browserbox < Formula
  desc "Remote browser isolation engine (commercial, bring your own license)"
  homepage "https://browserbox.io/go/cat-brew?to=truenas"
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
    libexec.install binary => "browserbox"
    chmod 0555, libexec/"browserbox"
    # The installer refuses a symlink, so bin/browserbox is a small script that
    # runs the real file by its real path.
    (bin/"browserbox").write <<~SH
      #!/bin/sh
      exec "#{libexec}/browserbox" "$@"
    SH
    chmod 0555, bin/"browserbox"
  end

  def caveats
    <<~EOS
      BrowserBox is commercial software and needs your own license key.
      Get a license or a 7-day evaluation: https://browserbox.io/go/cat-brew?to=truenas
      Terms: https://dosaygo.com/terms.txt
      License: https://github.com/BrowserBox/BrowserBox/blob/main/LICENSE.md

      Next, run these once, as your normal user (not root):
        browserbox --full-install <hostname> <email>
        bbx certify <your-license-key>
        bbx start

      <hostname> is the name or IP address you will browse to (localhost for this machine).
      <email> is the address for the certificate terms. --full-install asks
      "Do you agree and confirm licensed use? (yes/no)": answer yes only if you hold a license.
      bbx start prints a login link; open it in your own browser.

      On Ubuntu 24.04 there is no chromium package, so --full-install stops on
      "chromium-sandbox has no installation candidate". Install Google Chrome and the
      two small stand-in packages first. The steps are in the tap README:
        https://github.com/DO-SAY-GO/homebrew-tap#browserbox
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/browserbox --version")
  end
end
