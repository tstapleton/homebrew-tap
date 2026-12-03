class Drift < Formula
  desc "Show what exists on this machine but not on the remote or in the dotfiles repo"
  homepage "https://github.com/tstapleton/drift"
  # url and sha256 are rewritten by drift's release job on every release.
  url "https://github.com/tstapleton/drift/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "981f01eb0e0fb49a2bedf8afa50850472f90cffeff30749732eb506306c80212"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/drift --version")
  end
end
