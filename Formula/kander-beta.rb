class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.1.3"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.1.3/kander-darwin-arm64.tar.gz"
      sha256 "fc31e8328ca5be9c5df03a172b28289a6a771bedcee6b11eb746005e3c7a4903"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.1.3/kander-darwin-amd64.tar.gz"
      sha256 "a794dc7f9bd29d1344af24ca3bfabddc93dd3adda06fc1bbddd5a278ab2a2f26"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.1.3/kander-linux-arm64.tar.gz"
      sha256 "a31a902ff1f7096392fcc487fd46906c7f2a5538b3be340aed9d891852ca4621"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.1.3/kander-linux-amd64.tar.gz"
      sha256 "7269b195cf2b16fb7c7b73bf5bbcf950167961fac916de017310d26c3213b924"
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
    assert_equal "kander 2.1.3", shell_output("#{bin}/kander version").strip
  end
end
