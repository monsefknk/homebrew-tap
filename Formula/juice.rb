class Juice < Formula
  desc "MacBook battery health, charge state and charger details in plain words"
  homepage "https://github.com/monsefknk/Juice"
  url "https://github.com/monsefknk/Juice/releases/download/v0.1.2/juice-macos-universal.tar.gz"
  version "0.1.2"
  sha256 "154606a60ca9f6ac30d93939a8ecf8e8667a7b7d44c91310ef935167de5d6c73"
  license "MIT"

  depends_on :macos

  def install
    bin.install "juice"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/juice --version")
  end
end
