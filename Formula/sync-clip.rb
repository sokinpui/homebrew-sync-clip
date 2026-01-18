class SyncClip < Formula
  desc "Sync-clip: Remote clipboard synchronization tool"
  homepage "https://github.com/sokinpui/sync-clip"
  url "https://github.com/sokinpui/sync-clip/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "48785343a8f9a017b658e93446142f166ecadedc0fab542ae3a17d1232a3cc57"
  license "MIT"
  version "0.1.1"

  depends_on "go" => :build

  def install
    system "go", "mod", "download"

    system "go", "build", "-o", bin/"sc", "./cmd/sc/main.go"

    system "go", "build", "-o", bin/"scs", "./cmd/scs/main.go"

    (etc/"sync-clip").install "scs.conf"
  end

  service do
    run [opt_bin/"scs", "-c", etc/"sync-clip/scs.conf"]
    keep_alive true
    log_path var/"log/sync-clip.log"
    error_log_path var/"log/sync-clip.err.log"
  end

  def caveats
    <<~EOS
      The server configuration is located at:
        #{etc}/sync-clip/scs.conf

      To start the server service:
        brew services start sync-clip
    EOS
  end
end
