class Macup < Formula
  desc "Checks, updates and safe cache cleanup for a developer's Mac"
  homepage "https://github.com/VitaliiDeveloper/macup"
  url "https://github.com/VitaliiDeveloper/macup/releases/download/v3.8.0/macup-3.8.0-macos-universal.tar.gz"
  sha256 "30676d79e0386785282fa75d0a2f858bd48ce02506486fbfcb1c7088c294d874"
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
