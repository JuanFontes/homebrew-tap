class SecretShare < Formula
  desc "Share expiring messages through one-time links on a self-hosted server"
  homepage "https://juanfontes.github.io/one-time-secret-share/"
  version "2.0.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/JuanFontes/one-time-secret-share/releases/download/v2.0.1/secret-share-2.0.1-macos-arm64.tar.gz"
      sha256 "0aed84a9d9fd43fc6fbc87a24f513c01e1ce02db4d0237e3c78609e35b509dbb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JuanFontes/one-time-secret-share/releases/download/v2.0.1/secret-share-2.0.1-linux-arm64.tar.gz"
      sha256 "1daaa9a5ba4656c6a35612068fad45e334994199196df0fb08132f6b547c49a9"
    end
    on_intel do
      url "https://github.com/JuanFontes/one-time-secret-share/releases/download/v2.0.1/secret-share-2.0.1-linux-x86_64.tar.gz"
      sha256 "148753de12f3b2d7f19ca50c6c374703ed53b169a2658f8c9f1d9c0f3ce59ad1"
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
