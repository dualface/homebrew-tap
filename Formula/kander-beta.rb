class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-beta.12"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.12/kander-darwin-arm64.tar.gz"
      sha256 "90337e65e3ab5dc002e6c702b216b66c91fb5927a49dab3059c44e9b9d9c9104"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.12/kander-darwin-amd64.tar.gz"
      sha256 "53f0a044662283d241ec643afd60ca9d2286fa3655362c5cae9295a7662b34d1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.12/kander-linux-arm64.tar.gz"
      sha256 "c763b8947beefa54635b5ae3d34c23b8a7294bc950e0d41061ac1b0119d229e0"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.12/kander-linux-amd64.tar.gz"
      sha256 "1f89124607eedb64ac3f36a76cbe2adbdd7d27cfb6849b23a0f08d1efa348a4c"
    end
  end

  def install
    bin.install "kander"
  end

  test do
    assert_equal "kander 2.0.0-beta.12", shell_output("#{bin}/kander version").strip
  end
end
