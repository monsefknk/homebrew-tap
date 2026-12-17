class Frame < Formula
  desc "Turn raw App Store screenshots into framed marketing images"
  homepage "https://github.com/monsefknk/Frame"
  url "https://github.com/monsefknk/Frame/releases/download/v0.1.0/frame-macos-universal.tar.gz"
  version "0.1.0"
  sha256 "2f042d13faf493e5ebf46b4f632b6a40ff4257992674c5e18416ad6d917a95c5"
  license "MIT"

  depends_on :macos

  def install
    bin.install "frame"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/frame --version")
  end
end
