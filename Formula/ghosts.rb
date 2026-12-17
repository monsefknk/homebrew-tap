class Ghosts < Formula
  desc "List launch agents and daemons, and find those deleted apps left behind"
  homepage "https://github.com/monsefknk/Ghosts"
  url "https://github.com/monsefknk/Ghosts/releases/download/v0.1.0/ghosts-macos-universal.tar.gz"
  version "0.1.0"
  sha256 "bcc0c0e446656d1cac652f20881df3c9b5e02d1ab465d336db9a5a6c90c21cb7"
  license "MIT"

  depends_on :macos

  def install
    bin.install "ghosts"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ghosts --version")
  end
end
