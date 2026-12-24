class SecretShare < Formula
  desc "Share expiring messages through one-time links on a self-hosted server"
  homepage "https://juanfontes.github.io/one-time-secret-share/"
  version "2.2.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/JuanFontes/one-time-secret-share/releases/download/v2.2.0/secret-share-2.2.0-macos-arm64.tar.gz"
      sha256 "f622bc132d1bb1ff02a4853e23698c0d4acd2846069d67ca30aae5358a5b8c55"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JuanFontes/one-time-secret-share/releases/download/v2.2.0/secret-share-2.2.0-linux-arm64.tar.gz"
      sha256 "a1aef1bdbb802a070f9ce69d5cddf4d9eb85bf4901ce9819f8abbe82fc60d9fc"
    end
    on_intel do
      url "https://github.com/JuanFontes/one-time-secret-share/releases/download/v2.2.0/secret-share-2.2.0-linux-x86_64.tar.gz"
      sha256 "6241c2390ce9aef7614bb82941eaca64043aa7f1a4f25720076dbc29cd40657d"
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
