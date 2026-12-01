class Bigboard < Formula
  desc "Commit activity and contributors across your repositories, in chat and terminal"
  homepage "https://github.com/richhaase/bigboard"
  url "https://github.com/richhaase/bigboard/archive/refs/tags/v4.0.3.tar.gz"
  sha256 "3a5923ce8f75cff294fa936f96ce10199127bd91dd04eed6273a2c32b4092be6"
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
