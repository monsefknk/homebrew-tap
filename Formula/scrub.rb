class Scrub < Formula
  desc "Reclaim disk space from stale build folders and dependency caches"
  homepage "https://github.com/monsefknk/Scrub"
  url "https://github.com/monsefknk/Scrub/releases/download/v0.1.1/scrub-macos-universal.tar.gz"
  version "0.1.1"
  sha256 "461908eecc9a92cfe06c225684e0bdae28df13f403310c82fbaa828fb034bd62"
  license "MIT"

  depends_on :macos

  def install
    bin.install "scrub"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/scrub --version")
  end
end
