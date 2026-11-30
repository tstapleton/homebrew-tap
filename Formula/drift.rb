class Drift < Formula
  desc "Show what exists on this machine but not on the remote or in the dotfiles repo"
  homepage "https://github.com/tstapleton/drift"
  # url and sha256 are rewritten by drift's release job on every release.
  url "https://github.com/tstapleton/drift/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "8d5cb868814b6589f130ac39aaf9629ef1f42e08b3a73013719cce371e6a899e"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/drift --version")
  end
end
