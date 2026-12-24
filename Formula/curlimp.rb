class Curlimp < Formula
  desc "HTTP client with browser profiles and response exports"
  homepage "https://juanfontes.github.io/curlimp/"
  version "0.5.5"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/JuanFontes/curlimp/releases/download/v0.5.5/curlimp-0.5.5-macos-arm64.tar.gz"
      sha256 "1709e81e80b67d96f70a4340fe5cf29f49de666b0b369a9a38510a7b383e1c88"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/JuanFontes/curlimp/releases/download/v0.5.5/curlimp-0.5.5-linux-amd64.tar.gz"
      sha256 "476f793066baa6c2679597ab67d1b679ee32ef61b3510bcfdef9d13198de0480"
    end
    on_arm do
      url "https://github.com/JuanFontes/curlimp/releases/download/v0.5.5/curlimp-0.5.5-linux-arm64.tar.gz"
      sha256 "070e0396ebffd19250770b628e25eb8fb0b179f2eb81d12340f0a9c8e8687ef8"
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
