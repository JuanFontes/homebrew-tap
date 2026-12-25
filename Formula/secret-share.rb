class SecretShare < Formula
  desc "Share expiring messages through one-time links on a self-hosted server"
  homepage "https://juanfontes.github.io/one-time-secret-share/"
  version "2.3.2"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/JuanFontes/one-time-secret-share/releases/download/v2.3.2/secret-share-2.3.2-macos-arm64.tar.gz"
      sha256 "c073cd41f680737ffd154fcbb93515619c21d6aab2a79552025a8be911add021"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JuanFontes/one-time-secret-share/releases/download/v2.3.2/secret-share-2.3.2-linux-arm64.tar.gz"
      sha256 "838db18c43f35d355d3bb08c952c9f87873e5f721e326acd162cbd02baf066d9"
    end
    on_intel do
      url "https://github.com/JuanFontes/one-time-secret-share/releases/download/v2.3.2/secret-share-2.3.2-linux-x86_64.tar.gz"
      sha256 "b04bd40b355c92d1f3a545bc39b87689bb761194f1fa5210cea2e8b9704c316e"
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
