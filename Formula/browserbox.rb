class Browserbox < Formula
  desc "Remote browser isolation engine (commercial, bring your own license)"
  homepage "https://browserbox.io/go/cat-brew?to=truenas"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/BrowserBox/BrowserBox/releases/download/v21.1.4/browserbox-macos-arm64"
      sha256 "a3f1628a70ebccb6c8d0cf04bd50e6afe614fb1e91eef1c6bc532dbe65f01207"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BrowserBox/BrowserBox/releases/download/v21.1.4/browserbox-linux-arm64"
      sha256 "7c0e2e4d7561b23c45f978ea27875acd164b4deaa64067b2229d3aca2f7caaf1"
    end
    on_intel do
      url "https://github.com/BrowserBox/BrowserBox/releases/download/v21.1.4/browserbox-linux-x64"
      sha256 "fe8794ae88d776e8bc6baff6165200c2088a5f39cf223625ebeace3a39580b0f"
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
