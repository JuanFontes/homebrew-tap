class Dutop < Formula
  desc "Big folders, big files, and complete disk usage in two ranked panels"
  homepage "https://github.com/JuanFontes/dutop"
  version "0.3.0"
  license "MIT"

  on_macos do
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/JuanFontes/dutop/releases/download/v0.3.0/dutop-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "7113ed8d7b481af259d70babdc621c4c36c297843d8dfa5ccc1928de6e8b3ec9"
    end
    on_intel do
      url "https://github.com/JuanFontes/dutop/releases/download/v0.3.0/dutop-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "033dcb59dcddca36374ea7b5d60fa37e0a98a211f570f81d63a965c81ef8bb42"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JuanFontes/dutop/releases/download/v0.3.0/dutop-0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f7139a9978ce9f2470a026013ae6403cbb0b06b0b8fd60b0aa43c20bb402cd6b"
    end
    on_intel do
      url "https://github.com/JuanFontes/dutop/releases/download/v0.3.0/dutop-0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fa17962ffbe4f7f7ea51c16887c2b0975223b70fc2fba2f28414653647c4ecc1"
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
