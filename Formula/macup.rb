class Macup < Formula
  desc "Checks, updates and safe cache cleanup for a developer's Mac"
  homepage "https://github.com/VitaliiDeveloper/macup"
  url "https://github.com/VitaliiDeveloper/macup/releases/download/v3.5.1/macup-3.5.1-macos-universal.tar.gz"
  sha256 "b1d435bd988c8730c0af5eecb64adf42e3f1eda2012b514c852de3be15025356"
  license "FSL-1.1-MIT"

  depends_on macos: :ventura

  def install
    bin.install "macup"
  end

  test do
    assert_match "macup #{version}", shell_output("#{bin}/macup --version")
  end
end
