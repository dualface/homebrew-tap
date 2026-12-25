class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-rc.3"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-rc.3/kander-darwin-arm64.tar.gz"
      sha256 "741cd0a2d85a3d8369ba3fff310c50cb5e1ac2b20072d4eb8d1f39a6bbd5dafd"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-rc.3/kander-darwin-amd64.tar.gz"
      sha256 "7a4529512f8adbb31068e29811f2a256e332d5fb6a1b073818dc33594e320c4f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-rc.3/kander-linux-arm64.tar.gz"
      sha256 "67af93352d8d6235729b973cebafe1c64da91c0274f4a4bb38e2fb9b62dce103"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-rc.3/kander-linux-amd64.tar.gz"
      sha256 "2236b07300690af62be27eb19b05e381f4174d655242240a358f1f876b35ee8f"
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
    assert_equal "kander 2.0.0-rc.3", shell_output("#{bin}/kander version").strip
  end
end
