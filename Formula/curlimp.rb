class Curlimp < Formula
  desc "HTTP client with browser profiles and response exports"
  homepage "https://juanfontes.github.io/curlimp/"
  version "0.5.3"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/JuanFontes/curlimp/releases/download/v0.5.3/curlimp-0.5.3-macos-arm64.tar.gz"
      sha256 "170af59da7f2f747408e7e23a35811b8526903c6c1192ae5a671c846e3c9d502"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/JuanFontes/curlimp/releases/download/v0.5.3/curlimp-0.5.3-linux-amd64.tar.gz"
      sha256 "23e4623ae3228a5cd69a66da81961b8581928617a36ea85c481ceaa9ac90bb26"
    end
    on_arm do
      url "https://github.com/JuanFontes/curlimp/releases/download/v0.5.3/curlimp-0.5.3-linux-arm64.tar.gz"
      sha256 "cec0514ed1040a4e3c756bd4c956d5c0ca14c3df56cd01a11144b4ab32ca353f"
    end
  end

  # Keep the tested native library layout, signatures, licenses, and provenance.
  preserve_rpath
  skip_clean "libexec"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"curlimp"
    zsh_completion.install libexec/"completions/zsh/_curlimp"
  end

  def caveats
    <<~EOS
      Zsh profile completion is installed. If your shell already uses compinit,
      activate it in your current Zsh session with:
        source <(curlimp --completions zsh)

      Then type curlimp followed by a space and press Tab to discover browser profiles.
      For shell setup and completion tips:
        https://juanfontes.github.io/curlimp/docs/completion/
    EOS
  end

  test do
    assert_match "curlimp #{version}", shell_output("#{bin}/curlimp --version")
    assert_match "firefox147", shell_output("#{bin}/curlimp --list-profiles")
    assert_path_exists zsh_completion/"_curlimp"

    require "socket"
    server = TCPServer.new("127.0.0.1", 0)
    port = server.addr[1]
    child = fork do
      socket = server.accept
      while (line = socket.gets) && line != "\r\n"
        # Read the request headers before writing the fixture response.
      end
      body = "curlimp-homebrew\n"
      socket.write "HTTP/1.1 200 OK\r\nContent-Length: #{body.bytesize}\r\nConnection: close\r\n\r\n#{body}"
      socket.close
      server.close
    end
    begin
      assert_equal "curlimp-homebrew\n", shell_output(
        "#{bin}/curlimp --noproxy '*' -sS --fail --max-time 10 http://127.0.0.1:#{port}/status/200",
      )
    ensure
      server.close
      Process.kill("TERM", child)
      Process.wait(child)
    end
  end
end
