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

The formula installs the release binary for macOS (Apple silicon) or Linux (x86-64 and arm64).

```sh
brew install do-say-go/tap/browserbox
browserbox --full-install
```
