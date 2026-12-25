class Dutop < Formula
  desc "Big folders, big files, and complete disk usage in two ranked panels"
  homepage "https://github.com/JuanFontes/dutop"
  version "0.3.5"
  license "MIT"

  on_macos do
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/JuanFontes/dutop/releases/download/v0.3.5/dutop-0.3.5-aarch64-apple-darwin.tar.gz"
      sha256 "c4de56bb608185b997e19fb44a8706da0a33b076d2b6011af3695e2ef24308e0"
    end
    on_intel do
      url "https://github.com/JuanFontes/dutop/releases/download/v0.3.5/dutop-0.3.5-x86_64-apple-darwin.tar.gz"
      sha256 "5440493a28351b0480fb2e66dd39c97fd9e4171448a755b9bf7cf0433e1981e0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JuanFontes/dutop/releases/download/v0.3.5/dutop-0.3.5-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c143f22c11cb53011538bdb21440ebfd42f61267003ace11729be3fd77c3e487"
    end
    on_intel do
      url "https://github.com/JuanFontes/dutop/releases/download/v0.3.5/dutop-0.3.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3997c9f127f012c21d02832bf5a6a2a896ad532bbc42b0d833518958145df94d"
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
