class Bigboard < Formula
  desc "Commit activity and contributors across your repositories, in chat and terminal"
  homepage "https://github.com/richhaase/bigboard"
  url "https://github.com/richhaase/bigboard/archive/refs/tags/v4.0.1.tar.gz"
  sha256 "b95061be38cf9e499997ca6f8b6c0d28631e9fd78e0c9430ccb6cd92db94cd59"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "bundle", "skills", "assets"
    (bin/"bigboard").write <<~SH
      #!/bin/bash
      export BIGBOARD_COMMAND="#{opt_bin}/bigboard"
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bundle/server.cjs" "$@"
    SH
    chmod 0755, bin/"bigboard"
  end

  def caveats
    <<~EOS
      Run `bigboard install` to link BigBoard's skills and register its MCP
      server with Claude Code and Codex. Run it again after each upgrade.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/bigboard --version").strip
  end
end
