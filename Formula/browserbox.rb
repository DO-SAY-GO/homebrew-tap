class Browserbox < Formula
  desc "Remote browser isolation engine (commercial, bring your own license)"
  homepage "https://browserbox.io/go/cat-brew?to=truenas"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/BrowserBox/BrowserBox/releases/download/v21.1.6/browserbox-macos-arm64"
      sha256 "02795fe8d0b3c0c15fead2e84f622c05e03534a56cf71e46ecc2d8b1f68a0a3f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BrowserBox/BrowserBox/releases/download/v21.1.6/browserbox-linux-arm64"
      sha256 "34f74059f2257959be2f90d23ad85c6281e346c281fd73b0216f4e88d64d0583"
    end
    on_intel do
      url "https://github.com/BrowserBox/BrowserBox/releases/download/v21.1.6/browserbox-linux-x64"
      sha256 "5e0b8dfb6bb1ecde8b212156914e9bfe8dc7376ae6fa07ce8ec4096b048edc08"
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
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/browserbox --version")
  end
end
