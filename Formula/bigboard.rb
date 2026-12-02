class Bigboard < Formula
  desc "Commit activity and contributors across your repositories, in chat and terminal"
  homepage "https://github.com/richhaase/bigboard"
  url "https://github.com/richhaase/bigboard/archive/refs/tags/v4.0.4.tar.gz"
  sha256 "f11c82c984b8838bb0fda1766c7a8bf669e3cd839d28121fcb440d1f206035a4"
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
