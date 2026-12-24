class Curlimp < Formula
  desc "HTTP client with browser profiles and response exports"
  homepage "https://juanfontes.github.io/curlimp/"
  version "0.5.6"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/JuanFontes/curlimp/releases/download/v0.5.6/curlimp-0.5.6-macos-arm64.tar.gz"
      sha256 "78116a12d06fa33d187bc03b49431158a8d3f9b95b8b9d2c2008673219051c25"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/JuanFontes/curlimp/releases/download/v0.5.6/curlimp-0.5.6-linux-amd64.tar.gz"
      sha256 "6368818c73d663d88d4eaa0be81c5f4016848ada5028650a490b20e35d04d348"
    end
    on_arm do
      url "https://github.com/JuanFontes/curlimp/releases/download/v0.5.6/curlimp-0.5.6-linux-arm64.tar.gz"
      sha256 "c9dd4369170c560dd39fce67b31c257b1c25635f1bbbf253c7c77b0061797bfb"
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
