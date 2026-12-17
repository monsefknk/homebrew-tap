class Rook < Formula
  desc "Small, readable chess engine to play and analyze in the terminal"
  homepage "https://github.com/monsefknk/Rook"
  url "https://github.com/monsefknk/Rook/releases/download/v0.1.0/rook-macos-universal.tar.gz"
  version "0.1.0"
  sha256 "a15c220a66fcb25ee9a1cf01f9ef56f0e11e3b7dba34533c6b397ba2f2a8f1a9"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rook"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rook --version")
  end
end
