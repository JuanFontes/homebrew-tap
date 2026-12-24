class SecretShare < Formula
  desc "Share expiring messages through one-time links on a self-hosted server"
  homepage "https://juanfontes.github.io/one-time-secret-share/"
  version "2.0.3"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/JuanFontes/one-time-secret-share/releases/download/v2.0.3/secret-share-2.0.3-macos-arm64.tar.gz"
      sha256 "c5a549c9bed1f406f6c90052306659e2140bffcb642fa1d68f27e44d6505175a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JuanFontes/one-time-secret-share/releases/download/v2.0.3/secret-share-2.0.3-linux-arm64.tar.gz"
      sha256 "dcbd7b57f856d3cfb755b4e1c7f4dbdcade86cf2fe27d5cc0240d7cf8e0d6cc7"
    end
    on_intel do
      url "https://github.com/JuanFontes/one-time-secret-share/releases/download/v2.0.3/secret-share-2.0.3-linux-x86_64.tar.gz"
      sha256 "314cdda1dfdc98b2589ea1e41b37207baa3f5c48c28eebf6335a85a10422ff0e"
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
