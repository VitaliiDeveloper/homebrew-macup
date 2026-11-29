class Macup < Formula
  desc "Checks, updates and safe cache cleanup for a developer's Mac"
  homepage "https://github.com/VitaliiDeveloper/macup"
  url "https://github.com/VitaliiDeveloper/macup/releases/download/v3.1.0/macup-3.1.0-macos-universal.tar.gz"
  sha256 "372f1d7ec1fd6272ae17c6ffd364136c598e8a8eeed799bc5702db8bd0db6a63"
  license "MIT"

  depends_on macos: :ventura

  def install
    bin.install "macup"
  end

  test do
    assert_match "macup #{version}", shell_output("#{bin}/macup --version")
  end
end
