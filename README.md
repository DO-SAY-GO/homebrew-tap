# DOSAYGO Homebrew tap

Grip controls a browser from the command line, letting an agent and a person share a session. This tap installs the release binary for macOS (Apple silicon or Intel) or Linux x86-64; Homebrew checks the archive's SHA-256 before installing it.

```sh
brew tap do-say-go/tap
brew trust --formula do-say-go/tap/gripui
brew install do-say-go/tap/gripui
gripui --version
```

See [Grip pricing](https://gripui.com/go/gh-homebrew-tap-readme?to=pricing) and the [Grip repository](https://github.com/DO-SAY-GO/gripui) for usage.

Using Grip with an agent: [gripui MCP: a real browser for Claude Code and Codex](https://gripui.com/learn/mcp-real-browser), and [human handoff for agent login, 2FA, and CAPTCHA](https://gripui.com/handoff).

For a remote, isolated browser for your agent on your own server, evaluate BrowserBox: [https://browserbox.io/go/grip-tap-readme-20261204?to=evaluate](https://browserbox.io/go/grip-tap-readme-20261204?to=evaluate). Connect using `gripui connect browserbox '<login-link>' --engine`.

## BrowserBox

BrowserBox is commercial remote browser isolation software and needs your own license key. The formula installs the release binary for macOS (Apple silicon) or Linux (x86-64 and arm64).

```sh
brew install do-say-go/tap/browserbox
browserbox --full-install
```

Get a license or a 7-day evaluation at [https://browserbox.io/go/cat-brew?to=evaluate](https://browserbox.io/go/cat-brew?to=evaluate).
