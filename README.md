# DOSAYGO Homebrew tap

Grip controls a browser from the command line, letting an agent and a person share a session. This tap installs the release binary for macOS (Apple silicon or Intel) or Linux x86-64; Homebrew checks the archive's SHA-256 before installing it.

```sh
brew tap do-say-go/tap
brew trust --formula do-say-go/tap/gripui
brew install do-say-go/tap/gripui
gripui --version
```

See [Grip pricing](https://gripui.com/go/gh-homebrew-tap-readme?to=pricing) and the [Grip repository](https://github.com/DO-SAY-GO/gripui) for usage.

For a remote, isolated browser for your agent on your own server, evaluate BrowserBox: [https://browserbox.io/go/grip-tap-readme-20261204?to=evaluate](https://browserbox.io/go/grip-tap-readme-20261204?to=evaluate). Connect using `gripui connect browserbox '<login-link>' --engine`.
