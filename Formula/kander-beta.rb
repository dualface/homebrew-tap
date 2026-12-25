class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-rc.2"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-rc.2/kander-darwin-arm64.tar.gz"
      sha256 "9c299345836c6b32c66969fa15d56cf69f7168f762d5c82ec5ab957123c85d30"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-rc.2/kander-darwin-amd64.tar.gz"
      sha256 "fa932c6b142cd2d4b99b30f3309651a10c087e20ac5eb4ec7220c910f9491874"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-rc.2/kander-linux-arm64.tar.gz"
      sha256 "16f505843ef8ae972e9eb3628b280f4157608efaf530734c8cccc37f136f73a4"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-rc.2/kander-linux-amd64.tar.gz"
      sha256 "227a17afa5a405add2b7ed2fdaaf1df2e50b2c83d308cd546f8040e9202f9b7b"
    end
  end

  def install
    if OS.mac?
      prefix.install "Kander.app"
      bin.install_symlink prefix/"Kander.app/Contents/MacOS/kander"
    else
      bin.install "kander"
    end
  end

  test do
    assert_equal "kander 2.0.0-rc.2", shell_output("#{bin}/kander version").strip
  end
end
