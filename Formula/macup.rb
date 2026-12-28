class Macup < Formula
  desc "Checks, updates and safe cache cleanup for a developer's Mac"
  homepage "https://github.com/VitaliiDeveloper/macup"
  url "https://github.com/VitaliiDeveloper/macup/releases/download/v3.7.2/macup-3.7.2-macos-universal.tar.gz"
  sha256 "083004befc9be4d3b69b22755125c014825e7286a6698824746052340f96b6fd"
  license "FSL-1.1-MIT"

  depends_on macos: :ventura

  def install
    bin.install "macup"
  end

  def caveats
    return if !OS.mac? || Hardware::CPU.physical_cpu_arm64?

    "macup 3.8 and later do not support Intel Macs."
  end

  test do
    assert_match "macup #{version}", shell_output("#{bin}/macup --version")
  end
end
