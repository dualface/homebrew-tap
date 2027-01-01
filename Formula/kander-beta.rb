class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.1.1"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.1.1/kander-darwin-arm64.tar.gz"
      sha256 "170d9f4980fe9254a14660947aee4f35d53a1dd28c691bf1f64805068edb3c8e"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.1.1/kander-darwin-amd64.tar.gz"
      sha256 "bbd9567568b396fed015ca4479f3e097e541f7cbb0c2cae7723b85b3edfb4ccb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.1.1/kander-linux-arm64.tar.gz"
      sha256 "c2a8b188f48f4eb715e79711183e89ec73da0054c9544a297213f17ea8bf64f5"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.1.1/kander-linux-amd64.tar.gz"
      sha256 "64ba11381b0634d7e5a740c54261d051eecd446557912a93ce8c0c8b3ef8838e"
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
    assert_equal "kander 2.1.1", shell_output("#{bin}/kander version").strip
  end
end
