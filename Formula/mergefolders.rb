class Mergefolders < Formula
  desc "Combine folders without overwriting same-named files"
  homepage "https://github.com/Davin-X/mergefolders"
  url "https://github.com/Davin-X/mergefolders/releases/download/v0.3.4/mergefolders"
  version "0.3.4"
  sha256 "9865daa7570f9a940b0cc665d629acf3c63cc1495da38a04d4b7f9e067aab405"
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
