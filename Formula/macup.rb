class Macup < Formula
  desc "Checks, updates and safe cache cleanup for a developer's Mac"
  homepage "https://github.com/VitaliiDeveloper/macup"
  url "https://github.com/VitaliiDeveloper/macup/releases/download/v3.3.0/macup-3.3.0-macos-universal.tar.gz"
  sha256 "39190837c1f40ce798d85ebdf7de17bab6b25061447eb38c6cef77ab790dbde9"
  license "FSL-1.1-MIT"

  depends_on macos: :ventura

  def install
    bin.install "macup"
  end

  test do
    assert_match "macup #{version}", shell_output("#{bin}/macup --version")
  end
end
