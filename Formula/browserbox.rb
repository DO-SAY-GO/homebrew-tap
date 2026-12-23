class Browserbox < Formula
  desc "Remote browser isolation engine (commercial, bring your own license)"
  homepage "https://browserbox.io/go/cat-brew?to=truenas"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/BrowserBox/BrowserBox/releases/download/v21.1.11/browserbox-macos-arm64"
      sha256 "8081575948f72e27f58e5c12ff42269541933a1830bcf8fb892f6908743997ca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BrowserBox/BrowserBox/releases/download/v21.1.11/browserbox-linux-arm64"
      sha256 "1b1ba6af673a1543da4d183137ddd66ca90d35002165c85ec0d833be793100af"
    end
    on_intel do
      url "https://github.com/BrowserBox/BrowserBox/releases/download/v21.1.11/browserbox-linux-x64"
      sha256 "6f4ba3285c43a3ac776857ec37c23600bf19d74baa71e268f21f53d71d386e58"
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
