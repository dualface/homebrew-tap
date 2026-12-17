class Kander < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "1.6.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v1.6.5/kander-darwin-arm64.tar.gz"
      sha256 "9047a868246a47f71f52344388a0e503e7ac9c5ac9bf65f1e3148255c414bb05"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v1.6.5/kander-darwin-amd64.tar.gz"
      sha256 "8ecaca50e4d3531e67899defbdc0761568b78c36975d2e6fdfce71c2657e486f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v1.6.5/kander-linux-arm64.tar.gz"
      sha256 "eb91d6140d0270937e2b8b6d03a7ed40cd3647fba08ca0e09b5598d42aa32760"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v1.6.5/kander-linux-amd64.tar.gz"
      sha256 "e704b3f80a07b0604a478eba8e2fe63e3330f3e7b33fefd67616824b2f029ac5"
    end
  end

  def install
    bin.install "kander"
  end

  test do
    assert_equal "kander 1.6.5", shell_output("#{bin}/kander version").strip
  end
end
