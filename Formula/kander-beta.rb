class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-beta.24"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.24/kander-darwin-arm64.tar.gz"
      sha256 "43a88717adf9a0a63af132067c49286c0b627a2365577f1c72dcef10ed527b44"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.24/kander-darwin-amd64.tar.gz"
      sha256 "a0ff0a475f26faf92d42c8ebce97403798a1913242fcd7087684c76b416ac877"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.24/kander-linux-arm64.tar.gz"
      sha256 "e0a6a035d72c0c7bb7324580a4fafcb7a9912d2954b949a4a3a0a2ac0cb9f39e"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.24/kander-linux-amd64.tar.gz"
      sha256 "bece1a6706a2e654d44c599e93c8b0cd2c11f2782245bf0765406f3614eb789e"
    end
  end

  def install
    bin.install "kander"
  end

  test do
    assert_equal "kander 2.0.0-beta.24", shell_output("#{bin}/kander version").strip
  end
end
