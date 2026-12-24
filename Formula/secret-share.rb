class SecretShare < Formula
  desc "Share expiring messages through one-time links on a self-hosted server"
  homepage "https://juanfontes.github.io/one-time-secret-share/"
  version "2.3.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/JuanFontes/one-time-secret-share/releases/download/v2.3.0/secret-share-2.3.0-macos-arm64.tar.gz"
      sha256 "a4b4dd5dd52c443b83eeeadb92d650d9de3a036435339a166da4eb3936af2bac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JuanFontes/one-time-secret-share/releases/download/v2.3.0/secret-share-2.3.0-linux-arm64.tar.gz"
      sha256 "95b3c924af70af6722fdfe2e6a1598d852caa2a18109d2fdebf3ee01276639af"
    end
    on_intel do
      url "https://github.com/JuanFontes/one-time-secret-share/releases/download/v2.3.0/secret-share-2.3.0-linux-x86_64.tar.gz"
      sha256 "df03aa7dd1732d088c0d0bb5c5673af23da707a8d194d826b19ba6da24a67a1b"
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
