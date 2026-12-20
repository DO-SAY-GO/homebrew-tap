class Browserbox < Formula
  desc "Remote browser isolation engine (commercial, bring your own license)"
  homepage "https://browserbox.io/go/cat-brew?to=truenas"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/BrowserBox/BrowserBox/releases/download/v21.1.9/browserbox-macos-arm64"
      sha256 "82c0600fd55b6f3c66c6889cede076c8e08d7aaff673f950d7ec16c6b4323751"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BrowserBox/BrowserBox/releases/download/v21.1.9/browserbox-linux-arm64"
      sha256 "c78bdd5d62c1a484a29df2c499ac2542d8aed3ecbf42fbbf09e6c630cce74d17"
    end
    on_intel do
      url "https://github.com/BrowserBox/BrowserBox/releases/download/v21.1.9/browserbox-linux-x64"
      sha256 "dc8f0b97a09f190bb99cb30f317f6235bf5f79188b826c88d99bde10755a230e"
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
