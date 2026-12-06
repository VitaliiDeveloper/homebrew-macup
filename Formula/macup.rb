class Macup < Formula
  desc "Checks, updates and safe cache cleanup for a developer's Mac"
  homepage "https://github.com/VitaliiDeveloper/macup"
  url "https://github.com/VitaliiDeveloper/macup/releases/download/v3.6.0/macup-3.6.0-macos-universal.tar.gz"
  sha256 "9427e93ef8b229a9836960bddca56681971fa54c6f9a69c3171ce66ee3266c36"
  license "FSL-1.1-MIT"

  depends_on macos: :ventura

  def install
    bin.install "macup"
  end

  test do
    assert_match "macup #{version}", shell_output("#{bin}/macup --version")
  end
end
