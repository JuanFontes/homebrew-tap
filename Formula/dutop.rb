class Dutop < Formula
  desc "Big folders, big files, and complete disk usage in two ranked panels"
  homepage "https://github.com/JuanFontes/dutop"
  version "0.3.1"
  license "MIT"

  on_macos do
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/JuanFontes/dutop/releases/download/v0.3.1/dutop-0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "b360117ad96374d797a5c0e2fe51297428ac9c4b77acd9dd74651ce066f46ffc"
    end
    on_intel do
      url "https://github.com/JuanFontes/dutop/releases/download/v0.3.1/dutop-0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "b2a42d3c6e69e4790ea8840f6a5ad31b89e5eed9a672ecd74fe5631344ef8da0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JuanFontes/dutop/releases/download/v0.3.1/dutop-0.3.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2eb99d1c0d86b5cadb2e12645a5471360ea5f21f49a793683bd0c9d63123bc37"
    end
    on_intel do
      url "https://github.com/JuanFontes/dutop/releases/download/v0.3.1/dutop-0.3.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3deb717e6e1e7c6c28a13e497f61d7096055c5a3b58d211c40ec775e4bedffc3"
    end
  end

  def install
    bin.install "dutop"
    pkgshare.install "licenses"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dutop --version")
    (testpath/"sample/folder").mkpath
    (testpath/"sample/folder/data").write("x" * 8192)
    (testpath/"sample/file").write("x" * 4096)
    output = shell_output("#{bin}/dutop --top 4 #{testpath}/sample")
    assert_match "FOLDERS 1 / 1", output
    assert_match "FILES 1 / 1", output
    assert_match "TOTAL", output
    assert_match "folder/", output
    assert_match "between 1 and 99", shell_output("#{bin}/dutop --top 100 2>&1", 2)
  end
end
