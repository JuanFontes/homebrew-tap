class SecretShare < Formula
  desc "Share expiring messages through one-time links on a self-hosted server"
  homepage "https://juanfontes.github.io/one-time-secret-share/"
  version "2.1.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/JuanFontes/one-time-secret-share/releases/download/v2.1.0/secret-share-2.1.0-macos-arm64.tar.gz"
      sha256 "7ba2a8ab4eb5fb604002684578237289e9965b1b94ef2b2d51ed5cf8420abcf6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JuanFontes/one-time-secret-share/releases/download/v2.1.0/secret-share-2.1.0-linux-arm64.tar.gz"
      sha256 "8864f10e9bc0cca595b20ab59c703b8f10a69c60db8cd44b14bee1050ed8b299"
    end
    on_intel do
      url "https://github.com/JuanFontes/one-time-secret-share/releases/download/v2.1.0/secret-share-2.1.0-linux-x86_64.tar.gz"
      sha256 "5bb84b0ca66d55794bac3b0eeead4a98246fda01433cf2dc5dc586bcd2c9fa10"
    end
  end

  def install
    bin.install "secret-share"
    pkgshare.install "LICENSE", "lucide-license.txt", "qrcode-license.txt"
  end

  def caveats
    <<~EOS
      Use the same private directory for your database and key on every start.
        secret-share serve --port 5050 --data-dir "$HOME/.secret-share"

      Open http://127.0.0.1:5050 on this computer. Press Ctrl+C to stop.
      Check the installation in another terminal.
        secret-share doctor --port 5050 --data-dir "$HOME/.secret-share"
    EOS
  end

  test do
    assert_match "secret-share #{version}", shell_output("#{bin}/secret-share --version")
    assert_match "--data-dir", shell_output("#{bin}/secret-share --help")
    assert_path_exists pkgshare/"lucide-license.txt"
    assert_path_exists pkgshare/"qrcode-license.txt"
  end
end
