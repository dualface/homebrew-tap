class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-beta.8"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.8/kander-darwin-arm64.tar.gz"
      sha256 "17ed6b46bbb019ac337ca4b5f378375e2a822316f5a0f0b66e09729959a2bcd3"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.8/kander-darwin-amd64.tar.gz"
      sha256 "1352b5ace62f56c4ed09cd60d7cfa53337e48e126f0ce64996ede4e3d2377704"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.8/kander-linux-arm64.tar.gz"
      sha256 "f4f3289fa92e6522c4d945de497e54c66d132be7e9d162db4c30e5423f4cd063"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.8/kander-linux-amd64.tar.gz"
      sha256 "5582e9da2b7c4ccb74d2c399d683abe7930a09b40d74f4774a4dad84839b8b76"
    end
  end

  def install
    bin.install "kander"
  end

  test do
    assert_equal "kander 2.0.0-beta.8", shell_output("#{bin}/kander version").strip
  end
end
