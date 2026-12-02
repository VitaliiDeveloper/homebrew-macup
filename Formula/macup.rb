class Macup < Formula
  desc "Checks, updates and safe cache cleanup for a developer's Mac"
  homepage "https://github.com/VitaliiDeveloper/macup"
  url "https://github.com/VitaliiDeveloper/macup/releases/download/v3.4.0/macup-3.4.0-macos-universal.tar.gz"
  sha256 "5b36314f36a0ac3bcfe2bcc2cf07b8bfbe71e0f7298ca54144230e46309b00a2"
  license "FSL-1.1-MIT"

  depends_on macos: :ventura

  def install
    bin.install "macup"
  end

  test do
    assert_match "macup #{version}", shell_output("#{bin}/macup --version")
  end
end
