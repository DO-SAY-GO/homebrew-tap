# DOSAYGO Homebrew tap

Grip controls a browser from the command line, letting an agent and a person share a session. This tap installs the release binary for macOS (Apple silicon or Intel) or Linux x86-64; Homebrew checks the archive's SHA-256 before installing it.

**Need a Grip key?** Browser actions need a paid license: Solo Dev is $129/year (2 machines, 2-day refund) and Pro Runner is $499/year. [**Get a Grip license**](https://gripui.com/go/gh-homebrew-tap-grip-readme-key?to=pricing)

```sh
brew tap do-say-go/tap
brew trust --formula do-say-go/tap/gripui
brew install do-say-go/tap/gripui
gripui --version
```

See the [Grip repository](https://github.com/DO-SAY-GO/gripui) for usage.

Using Grip with an agent: [gripui MCP: a real browser for Claude Code and Codex](https://gripui.com/learn/mcp-real-browser), and [human handoff for agent login, 2FA, and CAPTCHA](https://gripui.com/handoff).

For a remote, isolated browser for your agent on your own server, evaluate BrowserBox: [https://browserbox.io/go/grip-tap-readme-20261204?to=truenas](https://browserbox.io/go/grip-tap-readme-20261204?to=truenas). Connect using `gripui connect browserbox '<login-link>' --engine`.

## BrowserBox

**Installed BrowserBox with Homebrew and need a key?** BrowserBox will not start without one. Commercial is $149/seat/year. To try it first: $29/seat for 7 days with any email (refunded when you buy), or $5 for 14 days with a company domain. [**Get your product key**](https://browserbox.io/go/gh-homebrew-tap-bbx-readme-key?to=truenas)

The formula installs the release binary for macOS (Apple silicon) or Linux (x86-64 and arm64). The steps below were tested on a clean Ubuntu 24.04 x86-64 machine, as a normal user with sudo (not root). macOS is not yet tested.

1. Prepare the machine (Ubuntu 24.04). Homebrew needs a compiler, and Ubuntu 24.04 has no `chromium` package, which BrowserBox's installer asks for. Install Google Chrome and two empty stand-in packages that point at it:

```sh
sudo apt-get update
sudo apt-get install -y build-essential curl git procps file equivs jq wget gnupg
wget -q -O - https://dl.google.com/linux/linux_signing_key.pub | sudo gpg --batch --yes --dearmor -o /usr/share/keyrings/google-chrome.gpg
echo "deb [arch=amd64 signed-by=/usr/share/keyrings/google-chrome.gpg] https://dl.google.com/linux/chrome/deb/ stable main" | sudo tee /etc/apt/sources.list.d/google-chrome.list
sudo apt-get update && sudo apt-get install -y google-chrome-stable
cd /tmp
for p in chromium chromium-sandbox; do
  printf "Section: misc\nPriority: optional\nStandards-Version: 3.9.2\nPackage: $p\nVersion: 1.0\nDepends: google-chrome-stable\nDescription: stand-in for google-chrome-stable\n" > $p.ctl
  equivs-build $p.ctl && sudo dpkg -i ${p}_*_all.deb
done
```

2. Install Homebrew (https://brew.sh), then BrowserBox:

```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
echo 'eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"' >> ~/.bashrc
eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
brew install do-say-go/tap/browserbox
```

3. Run the full install once. `<hostname>` is the name or IP address you will browse to (`localhost` on the same machine); `<email>` is the address for the certificate terms. It asks `Do you agree and confirm licensed use? (yes/no)`: answer `yes` if you hold a license.

```sh
browserbox --full-install localhost you@example.com
```

4. Enter your key, then start:

```sh
bbx certify YOUR_PRODUCT_KEY
bbx start
```

`bbx start` prints a login link. Open it in your browser (it uses a local certificate, so a browser on another machine shows a warning, or reach it through an SSH tunnel).
