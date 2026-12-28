class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.4"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.4/kander-darwin-arm64.tar.gz"
      sha256 "d9eca677dfe1cb204fbd7f110c44a7409512578cb57c71e1e19d91ab58a08057"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.4/kander-darwin-amd64.tar.gz"
      sha256 "c67451ec01d4053479fe713b3efd3c947465f460bf1578e67e84e0faa1a091c0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.4/kander-linux-arm64.tar.gz"
      sha256 "f73e97053fa8dd71c2c9d5916b017419b0daec68e79d17f87a7300176cf31f0a"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.4/kander-linux-amd64.tar.gz"
      sha256 "fdda730b89444f1eede2052db4170401410c0f4e17bf1368be43a038251f073e"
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
    assert_equal "kander 2.0.4", shell_output("#{bin}/kander version").strip
  end
end
