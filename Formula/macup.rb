class Macup < Formula
  desc "Checks, updates and safe cache cleanup for a developer's Mac"
  homepage "https://github.com/VitaliiDeveloper/macup"
  url "https://github.com/VitaliiDeveloper/macup/releases/download/v3.6.2/macup-3.6.2-macos-universal.tar.gz"
  sha256 "f1d07f80625b2437780f95fc771ed79ed7d908a79d813d506dd83893213375b7"
  license "FSL-1.1-MIT"

  depends_on macos: :ventura

  def install
    bin.install "macup"
  end

  test do
    assert_match "macup #{version}", shell_output("#{bin}/macup --version")
  end
end
