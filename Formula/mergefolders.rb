class Mergefolders < Formula
  desc "Combine folders without overwriting same-named files"
  homepage "https://github.com/Davin-X/mergefolders"
  url "https://github.com/Davin-X/mergefolders/releases/download/v0.3.2/mergefolders"
  version "0.3.2"
  sha256 "acf177a70daaf6357ead2ac9964ed8075347b500c70fe55799a1e343475bfed8"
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
