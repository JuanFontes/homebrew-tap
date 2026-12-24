class SecretShare < Formula
  desc "Share expiring messages through one-time links on a self-hosted server"
  homepage "https://juanfontes.github.io/one-time-secret-share/"
  version "2.0.2"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/JuanFontes/one-time-secret-share/releases/download/v2.0.2/secret-share-2.0.2-macos-arm64.tar.gz"
      sha256 "89650b777c796361a9889fbe80fe2e05a36d89e51c77e44b3714d39ca38c63ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JuanFontes/one-time-secret-share/releases/download/v2.0.2/secret-share-2.0.2-linux-arm64.tar.gz"
      sha256 "8232aa1d8e1646a713cd7a565f6a52100c64bce9ef0e35cab4fecc7d8bc83042"
    end
    on_intel do
      url "https://github.com/JuanFontes/one-time-secret-share/releases/download/v2.0.2/secret-share-2.0.2-linux-x86_64.tar.gz"
      sha256 "194ee2ff8e3c4bf9e1f8a7c28acbfb7c23fd61c352dd5685802cb05334711a2e"
    end
  end

  def install
    bin.install "secret-share"
    pkgshare.install "LICENSE", "lucide-license.txt"
  end

  def caveats
    <<~EOS
      Use the same private directory for your database and key on every start.
        secret-share serve --port 5050 --data-dir "$HOME/.secret-share"

      Open http://127.0.0.1:5050 on this computer. Press Ctrl+C to stop.
    EOS
  end

  test do
    assert_match "secret-share #{version}", shell_output("#{bin}/secret-share --version")
    assert_match "--data-dir", shell_output("#{bin}/secret-share --help")
    assert_path_exists pkgshare/"lucide-license.txt"
  end
end
