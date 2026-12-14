class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-beta.18"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.18/kander-darwin-arm64.tar.gz"
      sha256 "e53490caf4a4ee203aaf79dd1a52a4fdd30e389818b459b9160546c8d038adfa"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.18/kander-darwin-amd64.tar.gz"
      sha256 "fb14726ad08a26fc2bc240289c1108bd72d5657b6bb0f038571a990ccccb150c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.18/kander-linux-arm64.tar.gz"
      sha256 "b658530c5796373425a328e3e3457ef6d1792de68e143425de3bc2c776bccd80"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.18/kander-linux-amd64.tar.gz"
      sha256 "2d6125a69001510ee7a8fe3d78ea817a3f4bf4515aa944c6dd75e1b99f84fca4"
    end
  end

  def install
    bin.install "kander"
  end

  test do
    assert_equal "kander 2.0.0-beta.18", shell_output("#{bin}/kander version").strip
  end
end
