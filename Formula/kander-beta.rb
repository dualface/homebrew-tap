class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.5"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.5/kander-darwin-arm64.tar.gz"
      sha256 "8b3592533f6d0792e06600d25ca938bb7386afa5d145333dcc485a95dfeaa78a"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.5/kander-darwin-amd64.tar.gz"
      sha256 "b42640899ed98677dc08c905efdf70261fc07463e31349b922c9dd62a0d3bd74"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.5/kander-linux-arm64.tar.gz"
      sha256 "33dfd09b58fa67d44569ec849f291e15477d546c76f68633b103b83f2b4e640f"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.5/kander-linux-amd64.tar.gz"
      sha256 "75c74fe41968b4e7fdf44916f3c041ece1636d70da3bca0177705b0800ce5e3a"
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
    assert_equal "kander 2.0.5", shell_output("#{bin}/kander version").strip
  end
end
