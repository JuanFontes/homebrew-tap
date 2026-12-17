class SecretShare < Formula
  desc "Share expiring messages through one-time links on a self-hosted server"
  homepage "https://juanfontes.github.io/one-time-secret-share/"
  version "2.0.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/JuanFontes/one-time-secret-share/releases/download/v2.0.0/secret-share-2.0.0-macos-arm64.tar.gz"
      sha256 "c47411a7d93eca6cb2f15fc6bd348fe4af5fa731bd42f50ffea755e6cccd51c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JuanFontes/one-time-secret-share/releases/download/v2.0.0/secret-share-2.0.0-linux-arm64.tar.gz"
      sha256 "3987c6b3a7b4240ad74f261411589503845f3a8d7fd01e95fee150192593e36a"
    end
    on_intel do
      url "https://github.com/JuanFontes/one-time-secret-share/releases/download/v2.0.0/secret-share-2.0.0-linux-x86_64.tar.gz"
      sha256 "c31e9b3359c3e8a4874a64080bcb6ddc05dbabc9e224adf33b0d5542142e33df"
    end
  end

  def install
    bin.install "secret-share"
    pkgshare.install "LICENSE", "lucide-license.txt"
  end

  def caveats
    <<~EOS
      Use the same private directory for your database and key on every start.
        secret-share --data-dir "$HOME/.secret-share"

      Open http://127.0.0.1:5050 on this computer. Press Ctrl+C to stop.
    EOS
  end

  test do
    assert_match "secret-share #{version}", shell_output("#{bin}/secret-share --version")
    assert_match "--data-dir", shell_output("#{bin}/secret-share --help")
    assert_path_exists pkgshare/"lucide-license.txt"
  end
end
