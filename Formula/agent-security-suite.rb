class AgentSecuritySuite < Formula
  desc "MCP lock, PII shield, secret injector and slopsquat guard for AI agents"
  homepage "https://github.com/raghavkhandal72-coder/agent-security-suite"
  url "https://github.com/raghavkhandal72-coder/agent-security-suite/archive/refs/tags/v0.2.0.tar.gz"
  # 6b9849881192ec56805edc18b497a8565ade478f119c03ede58402c46509b105: fill in the real SHA-256 of the
  # v0.2.0 tag tarball once the release is published
  # (shasum -a 256 v0.2.0.tar.gz). Do not ship a guessed hash.
  sha256 "6b9849881192ec56805edc18b497a8565ade478f119c03ede58402c46509b105"
  license "MIT"
  head "https://github.com/raghavkhandal72-coder/agent-security-suite.git", branch: "main"

  depends_on "rust" => :build

  def install
    # Cargo workspace: install each binary crate (suite-policy is a
    # library crate with no binary).
    %w[mcp-lock pii-shield env-ghost slop-guard].each do |crate|
      system "cargo", "install", "--locked", "--root", prefix,
             "--path", "crates/#{crate}"
    end
  end

  test do
    assert_match "slop-guard", shell_output("#{bin}/slop-guard --help")
    assert_match "mcp-lock", shell_output("#{bin}/mcp-lock --help")
  end
end
