class Vet < Formula
  desc "Check a Mac app's signer, notarization, Rosetta needs and entitlements"
  homepage "https://github.com/monsefknk/Vet"
  url "https://github.com/monsefknk/Vet/releases/download/v0.1.0/vet-macos-universal.tar.gz"
  version "0.1.0"
  sha256 "8f89c7a1298e4c569a83ee42eb40736a75fd7b5cae40662a35cce3a62edd63aa"
  license "MIT"

  depends_on :macos

  def install
    bin.install "vet"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vet --version")
  end
end
