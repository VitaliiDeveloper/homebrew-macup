class Macup < Formula
  desc "Checks, updates and safe cache cleanup for a developer's Mac"
  homepage "https://github.com/VitaliiDeveloper/macup"
  url "https://github.com/VitaliiDeveloper/macup/releases/download/v3.0.0/macup-3.0.0-macos-universal.tar.gz"
  sha256 "5bf63be1751ff4fa4baf40fbc37671600892d3e25108d28015d91a2d95c568f2"
  license "MIT"

  depends_on macos: :ventura

  def install
    bin.install "macup"
  end

  test do
    assert_match "macup #{version}", shell_output("#{bin}/macup --version")
  end
end
