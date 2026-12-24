class Browserbox < Formula
  desc "Remote browser isolation engine (commercial, bring your own license)"
  homepage "https://browserbox.io/go/cat-brew?to=truenas"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/BrowserBox/BrowserBox/releases/download/v21.2.1/browserbox-macos-arm64"
      sha256 "4d2c5471d742efb57df3756594ae6567aeaae6381fc6c447fa5d538525ed6f97"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BrowserBox/BrowserBox/releases/download/v21.2.1/browserbox-linux-arm64"
      sha256 "c69fadafa797402519e229b3cb571c5fa6aeea4d027da189ff2ad95965049a31"
    end
    on_intel do
      url "https://github.com/BrowserBox/BrowserBox/releases/download/v21.2.1/browserbox-linux-x64"
      sha256 "52b929b95cd00328e764ecd4c97070ef9f5186e44f84ea32c8af46a53b225a0a"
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
      Evaluate: free 14-day reviewed organization, US$5 14-day eligible company domain, or US$29 per seat for 7 days: https://browserbox.io/go/cat-brew?to=evaluate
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
