class Mergefolders < Formula
  desc "Combine folders without overwriting same-named files"
  homepage "https://github.com/Davin-X/mergefolders"
  url "https://github.com/Davin-X/mergefolders/releases/download/v0.3.0/mergefolders"
  version "0.3.0"
  sha256 "1f0934f1a0c49a34a34f53b7c7d01e0188eb28e6c1248909632578c16be1d2c6"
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
