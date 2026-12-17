class Loud < Formula
  desc "Measure integrated loudness, loudness range and true peak (EBU R 128)"
  homepage "https://github.com/monsefknk/Loud"
  url "https://github.com/monsefknk/Loud/releases/download/v0.1.0/loud-macos-universal.tar.gz"
  version "0.1.0"
  sha256 "1dae3b556cad23a99d2a6be47c96a2b0873f87d184544a3f8e01d791ea514cfe"
  license "MIT"

  depends_on :macos

  def install
    bin.install "loud"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/loud --version")
  end
end
