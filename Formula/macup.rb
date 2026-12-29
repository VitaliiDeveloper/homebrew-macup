class Macup < Formula
  desc "Checks, updates and safe cache cleanup for a developer's Mac"
  homepage "https://github.com/VitaliiDeveloper/macup"
  url "https://github.com/VitaliiDeveloper/macup/releases/download/v3.8.1/macup-3.8.1-macos-universal.tar.gz"
  sha256 "046d9f9df6d31f53d60350cf8aea43e620f436128dac6732d5d3c1eff761fbcb"
  license :cannot_represent # Macup Community License 1.0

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
