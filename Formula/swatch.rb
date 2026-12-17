class Swatch < Formula
  desc "Pull the dominant colours out of any image, with terminal swatches"
  homepage "https://github.com/monsefknk/Swatch"
  url "https://github.com/monsefknk/Swatch/releases/download/v0.1.0/swatch-macos-universal.tar.gz"
  version "0.1.0"
  sha256 "3a9c551dd8b6144288284835bdf71e27980edecce10ae6915fce3403e0f35cac"
  license "MIT"

  depends_on :macos

  def install
    bin.install "swatch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/swatch --version")
  end
end
