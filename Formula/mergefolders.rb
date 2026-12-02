class Mergefolders < Formula
  desc "Combine folders without overwriting same-named files"
  homepage "https://github.com/Davin-X/mergefolders"
  url "https://github.com/Davin-X/mergefolders/releases/download/v0.3.3/mergefolders"
  version "0.3.3"
  sha256 "1a6dbdb4ee0f374da7923378b7feca605cfaca3742b220a87a0d21f4ca499178"
  license "MIT"

  depends_on :macos

  def install
    bin.install "mergefolders"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mergefolders --version")
    (testpath/"a/x").write "a"
    mkdir testpath/"out"
    system bin/"mergefolders", "--to", testpath/"out", testpath/"a"
    assert_path_exists testpath/"out/x"
  end
end
