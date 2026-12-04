class Dutop < Formula
  desc "Big folders, big files, and complete disk usage in two ranked panels"
  homepage "https://github.com/JuanFontes/dutop"
  version "0.3.2"
  license "MIT"

  on_macos do
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/JuanFontes/dutop/releases/download/v0.3.2/dutop-0.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "82938080cd6f9d391bfc3d371c9868d1a635f0b43425674f71a26f7b8b949dbd"
    end
    on_intel do
      url "https://github.com/JuanFontes/dutop/releases/download/v0.3.2/dutop-0.3.2-x86_64-apple-darwin.tar.gz"
      sha256 "06fc41fc911e03342984cdeedbfaf932ed2a616ff27a8b63eb7064671118530f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JuanFontes/dutop/releases/download/v0.3.2/dutop-0.3.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "31dfe4f1825be03410f017e13a7eebd13970935c002b6da3afa8e2a72142d8e1"
    end
    on_intel do
      url "https://github.com/JuanFontes/dutop/releases/download/v0.3.2/dutop-0.3.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4f8c10bcaef8d22c58ff921aee96486752577f2a016e528eb8bbe10a66fc406c"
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
