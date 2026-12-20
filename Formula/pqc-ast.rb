class PqcAst < Formula
  desc "Tree-sitter AST scanner for quantum-vulnerable and weak cryptography"
  homepage "https://github.com/raghavkhandal72-coder/pqc-ast"
  url "https://github.com/raghavkhandal72-coder/pqc-ast/archive/refs/tags/v0.5.0.tar.gz"
  # TODO-REPLACE-AFTER-RELEASE: fill in the real SHA-256 of the
  # v0.5.0 tag tarball once the release is published
  # (shasum -a 256 v0.5.0.tar.gz). Do not ship a guessed hash.
  sha256 "TODO-REPLACE-AFTER-RELEASE"
  license "MIT"
  head "https://github.com/raghavkhandal72-coder/pqc-ast.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--locked", "--root", prefix, "--path", "."
  end

  test do
    assert_match "pqc-ast", shell_output("#{bin}/pqc-ast --version")
  end
end
