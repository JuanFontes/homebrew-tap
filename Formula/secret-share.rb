class SecretShare < Formula
  desc "Share expiring messages through one-time links on a self-hosted server"
  homepage "https://juanfontes.github.io/one-time-secret-share/"
  version "2.3.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/JuanFontes/one-time-secret-share/releases/download/v2.3.1/secret-share-2.3.1-macos-arm64.tar.gz"
      sha256 "3bb141084c75088d12115039dc69686a595eecd955fece9a377c815d968f055a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JuanFontes/one-time-secret-share/releases/download/v2.3.1/secret-share-2.3.1-linux-arm64.tar.gz"
      sha256 "00927c3340ba1c296e6d808fbdd11dc3deb5a8ab6d0069c0422833724a80c65f"
    end
    on_intel do
      url "https://github.com/JuanFontes/one-time-secret-share/releases/download/v2.3.1/secret-share-2.3.1-linux-x86_64.tar.gz"
      sha256 "5c801eb2d7d5998a41cd12128e292ee6b3898fa6a970fa4b474c52eecd6eaac0"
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
