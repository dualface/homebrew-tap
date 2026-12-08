class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-beta.15"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.15/kander-darwin-arm64.tar.gz"
      sha256 "81db76d130af43fc65e8e8b4cea0cdbc81aedb33cec95a808168a166fa701b33"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.15/kander-darwin-amd64.tar.gz"
      sha256 "e2808319216da2d2e76f648da438699f3506aa63ba5ab7bbeb31d035203abe8c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.15/kander-linux-arm64.tar.gz"
      sha256 "b888668ae3edfbf792013dc66f25b9a04e1dced88b0e5e827a46b6d09a64d093"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.15/kander-linux-amd64.tar.gz"
      sha256 "d456273876dacd8ebf3de4b3b2811bc203a3d338a356fb67bd15808ae9b56802"
    end
  end

  def install
    bin.install "kander"
  end

  test do
    assert_equal "kander 2.0.0-beta.15", shell_output("#{bin}/kander version").strip
  end
end
