class Dutop < Formula
  desc "Big folders, big files, and complete disk usage in two ranked panels"
  homepage "https://github.com/JuanFontes/dutop"
  version "0.2.0"
  license "MIT"

  on_macos do
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/JuanFontes/dutop/releases/download/v0.2.0/dutop-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "804c8166b9b6951aecc1c6184915cedd83fc416d5b2ce478732e828e58f32156"
    end
    on_intel do
      url "https://github.com/JuanFontes/dutop/releases/download/v0.2.0/dutop-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "d619cbc797c4c1fbe97333084b458dd69578248b86147d87dfa884e589986dc8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JuanFontes/dutop/releases/download/v0.2.0/dutop-0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "53edaf061856325da61f608aa56fa2b908200410dab823e42aafc2cf07478819"
    end
    on_intel do
      url "https://github.com/JuanFontes/dutop/releases/download/v0.2.0/dutop-0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a92dd29503a70b60a1f5559996765d8b07392ffba8515f3dee0c286a8d5ec074"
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
