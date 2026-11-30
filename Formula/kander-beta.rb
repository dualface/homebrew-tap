class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-beta.10"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.10/kander-darwin-arm64.tar.gz"
      sha256 "fe68366cafe0ba08373e63a9ebfc6a5268fb8051ff371b3d52a6b98e1b8610e8"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.10/kander-darwin-amd64.tar.gz"
      sha256 "57c4dc5b8d88657a5810b972db6bdc4329acfdc30ca9c71f810709f6d53d31b0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.10/kander-linux-arm64.tar.gz"
      sha256 "fdfed5cb9ce0535d830b81b3cc14a236972c99fd71e195460e52a18c767a490f"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.10/kander-linux-amd64.tar.gz"
      sha256 "9cd54d051a9e6867bad0de196a559be40df4ec36af9b3bad865353d7c58e6caf"
    end
  end

  def install
    bin.install "kander"
  end

  test do
    assert_equal "kander 2.0.0-beta.10", shell_output("#{bin}/kander version").strip
  end
end
