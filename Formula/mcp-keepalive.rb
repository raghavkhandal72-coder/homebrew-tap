class McpKeepalive < Formula
  desc "Crash-restart and session-rehydration proxy for MCP servers"
  homepage "https://github.com/raghavkhandal72-coder/mcp-keepalive"
  url "https://github.com/raghavkhandal72-coder/mcp-keepalive/archive/refs/tags/v0.2.0.tar.gz"
  # 9fb99e75a9b2843acc24c4d5ac9f7ffab4744bb01d5416b1527057b318ea913b: fill in the real SHA-256 of the
  # v0.2.0 tag tarball once the release is published
  # (shasum -a 256 v0.2.0.tar.gz). Do not ship a guessed hash.
  sha256 "9fb99e75a9b2843acc24c4d5ac9f7ffab4744bb01d5416b1527057b318ea913b"
  license "MIT"
  head "https://github.com/raghavkhandal72-coder/mcp-keepalive.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--locked", "--root", prefix, "--path", "."
  end

  test do
    assert_match "mcp-keepalive", shell_output("#{bin}/mcp-keepalive --help")
  end
end
