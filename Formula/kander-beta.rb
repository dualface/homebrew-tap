class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-beta.20"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.20/kander-darwin-arm64.tar.gz"
      sha256 "4b4a38587861eb2e2eabcc940f66b726394d1cc4a1d1072362e541a2423e22ef"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.20/kander-darwin-amd64.tar.gz"
      sha256 "2a670bc878b4acbd4d7737f687056cdf249f53b433724dc1a1bda02d87515497"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.20/kander-linux-arm64.tar.gz"
      sha256 "0f96a10fe687cc67836cc50580caa0a6d4772b4f30980a44a02d3c29124bfe1f"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.20/kander-linux-amd64.tar.gz"
      sha256 "0de006ae753b4a53f0eec9885d23293f8c3aa527821b0d94eeb8f1c2c07302f0"
    end
  end

  def install
    bin.install "kander"
  end

  test do
    assert_equal "kander 2.0.0-beta.20", shell_output("#{bin}/kander version").strip
  end
end
