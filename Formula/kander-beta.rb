class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.1.0"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.1.0/kander-darwin-arm64.tar.gz"
      sha256 "a229499488d7d6038a04f7d35c1a325ac5a73bf210bc574923c73526ce3d1fbf"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.1.0/kander-darwin-amd64.tar.gz"
      sha256 "360f97861aceae928a22f9385c5f7cc372c57cc586812ab9f923288184dfba31"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.1.0/kander-linux-arm64.tar.gz"
      sha256 "2b217281cdfaea5aa492055e3432798ff22f501bac75d9b03c028313694c5071"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.1.0/kander-linux-amd64.tar.gz"
      sha256 "ebf310f66f47f313b783fe87ea90f42aa5dee6baad99a65c1ee64895148a9910"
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
    assert_equal "kander 2.1.0", shell_output("#{bin}/kander version").strip
  end
end
