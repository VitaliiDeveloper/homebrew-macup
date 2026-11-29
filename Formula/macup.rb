class Macup < Formula
  desc "Checks, updates and safe cache cleanup for a developer's Mac"
  homepage "https://github.com/VitaliiDeveloper/macup"
  url "https://github.com/VitaliiDeveloper/macup/releases/download/v3.2.0/macup-3.2.0-macos-universal.tar.gz"
  sha256 "079548f28b2ecdecb60256c18a4181fc7a5bcdf89f334a5f28821d8fd2e6e0f6"
  license "MIT"

  depends_on macos: :ventura

  def install
    bin.install "macup"
  end

  test do
    assert_match "macup #{version}", shell_output("#{bin}/macup --version")
  end
end
