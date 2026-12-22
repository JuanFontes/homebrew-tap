class Dutop < Formula
  desc "Big folders, big files, and complete disk usage in two ranked panels"
  homepage "https://github.com/JuanFontes/dutop"
  version "0.3.3"
  license "MIT"

  on_macos do
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/JuanFontes/dutop/releases/download/v0.3.3/dutop-0.3.3-aarch64-apple-darwin.tar.gz"
      sha256 "e2f1642301dc008b4c2b9eeac87e6f45cfc4674284b03185c0cc7eb3e8942afb"
    end
    on_intel do
      url "https://github.com/JuanFontes/dutop/releases/download/v0.3.3/dutop-0.3.3-x86_64-apple-darwin.tar.gz"
      sha256 "efb48db0e08cbe2030639c5c3b82c3b8ec1af8b8372d09134f1994ccc94728e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JuanFontes/dutop/releases/download/v0.3.3/dutop-0.3.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1c92bdb88744a7dc6ee3e66a6996fef9eb9660f48fcb5df89c841e23e52ba4b7"
    end
    on_intel do
      url "https://github.com/JuanFontes/dutop/releases/download/v0.3.3/dutop-0.3.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ccdf4a550758ace42bad97113f557ba90cee9870d70ff56781f8dbfa015a7604"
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
