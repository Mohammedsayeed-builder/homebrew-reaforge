class Reaforge < Formula
  desc "Static, evidence-led APK understanding MCP server"
  homepage "https://github.com/Mohammedsayeed-builder/REAforge"
  url "https://github.com/Mohammedsayeed-builder/REAforge/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "076d8b139ed37902015f734ee347664f46d7997f86b033fa0450d9055f5e7fa8"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "ci", "--no-audit", "--no-fund"
    system "npm", "run", "build"
    system "npm", "prune", "--omit=dev", "--no-audit", "--no-fund"

    libexec.install "dist", "scripts", "node_modules", "package.json", "README.md", "LICENSE"

    node = Formula["node"].opt_bin/"node"
    {
      "reaforge" => "dist/server/reader-main.js",
      "reaforge-combined" => "dist/server/combined-main.js",
      "reaforge-connect" => "scripts/connect.mjs",
    }.each do |name, entry|
      (bin/name).write <<~SH
        #!/bin/bash
        exec "#{node}" "#{libexec}/#{entry}" "$@"
      SH
      chmod 0755, bin/name
    end
  end

  def caveats
    <<~EOS
      REAforge needs a JADX headless MCP JAR before it can decompile APKs:

        export REA_JADX_MCP_JAR=/path/to/jadx-headless-mcp-0.8.0-all.jar

      Apktool is optional and used for resource decoding:

        export REA_APKTOOL_COMMAND=/path/to/apktool

      Register a client with:

        reaforge-connect install opencode

      Or print a client config with:

        reaforge-connect print opencode
    EOS
  end

  test do
    assert_match "reaforge", shell_output("#{bin}/reaforge-connect print json")
  end
end
