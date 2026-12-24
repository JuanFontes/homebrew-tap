class Dutop < Formula
  desc "Big folders, big files, and complete disk usage in two ranked panels"
  homepage "https://github.com/JuanFontes/dutop"
  version "0.3.4"
  license "MIT"

  on_macos do
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/JuanFontes/dutop/releases/download/v0.3.4/dutop-0.3.4-aarch64-apple-darwin.tar.gz"
      sha256 "87f2d180572b754a51243d9c97747b7095882ddbd5572263010c219fecb2467d"
    end
    on_intel do
      url "https://github.com/JuanFontes/dutop/releases/download/v0.3.4/dutop-0.3.4-x86_64-apple-darwin.tar.gz"
      sha256 "1608ad0e7578f258935ec5bdd0a3f3b51a8c03bb00751e942c6074579b547087"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JuanFontes/dutop/releases/download/v0.3.4/dutop-0.3.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6e72b4d4bbef0788d616ea548f2b2e89458157ce30b7916cca3c4dc329635164"
    end
    on_intel do
      url "https://github.com/JuanFontes/dutop/releases/download/v0.3.4/dutop-0.3.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6c7d3c99b2b3e2ba5329dd532f05e6005e7fb76077619aafa3648a446b1f8f82"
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
