class Mergefolders < Formula
  desc "Combine folders without overwriting same-named files"
  homepage "https://github.com/Davin-X/mergefolders"
  url "https://github.com/Davin-X/mergefolders/releases/download/v0.3.1/mergefolders"
  version "0.3.1"
  sha256 "f8a39699ae7bdc9318d4fe6d3e6d912322b01aa89526061d84a9e19591d486c3"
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
