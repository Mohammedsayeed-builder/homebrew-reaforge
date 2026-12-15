# homebrew-reaforge

Homebrew tap for [REAforge](https://github.com/Mohammedsayeed-builder/REAforge),
a static, evidence-led APK understanding MCP server.

```bash
brew install Mohammedsayeed-builder/reaforge/reaforge
```

or:

```bash
brew tap Mohammedsayeed-builder/reaforge
brew install reaforge
```

The formula installs Node.js, builds REAforge from the tagged source archive,
and links `reaforge`, `reaforge-combined` and `reaforge-connect`.

REAforge still needs its static-analysis providers configured:

```bash
export REA_JADX_MCP_JAR=/path/to/jadx-headless-mcp-0.8.0-all.jar
export REA_APKTOOL_COMMAND=/path/to/apktool   # optional, deep mode
reaforge-connect doctor
```

See the [main README](https://github.com/Mohammedsayeed-builder/REAforge#readme)
for clients, tools and limitations.
