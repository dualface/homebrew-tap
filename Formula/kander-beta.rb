class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.6"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.6/kander-darwin-arm64.tar.gz"
      sha256 "23e33099d04081f8405147293995652ac8b58b0124966e44a3eb3cbbaed96278"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.6/kander-darwin-amd64.tar.gz"
      sha256 "d18d535d39adb2dc51dc2589075006f1f49fd4296d9d314d4a865a00e0c17ed2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.6/kander-linux-arm64.tar.gz"
      sha256 "47d61d296d1138203a8b6baefc3ad385bbfd72dcd9fb9405b881f90c5fdcf0d9"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.6/kander-linux-amd64.tar.gz"
      sha256 "65e89ed3dd40fd93dd792960636e02264732d7bfb2ef85fa09f0f2001a83a5d7"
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
    assert_equal "kander 2.0.6", shell_output("#{bin}/kander version").strip
  end
end
