class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-beta.16"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.16/kander-darwin-arm64.tar.gz"
      sha256 "b482f0ee701d37287cd933ea002859d89deaf2788d13c244a6a488e6b064635a"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.16/kander-darwin-amd64.tar.gz"
      sha256 "2e26ec1c2e354a55f8942e81970bf126363015c2e9b8aa9df97b34d72a1c9c1e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.16/kander-linux-arm64.tar.gz"
      sha256 "4073595bb05591ec43a851559c54621fe0b054475073e94d908a78834a5dc26d"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.16/kander-linux-amd64.tar.gz"
      sha256 "3400a91669bb63f0ee1dc646cbc2323763e0ae045c77f8bd04343c931235ff6a"
    end
  end

  def install
    bin.install "kander"
  end

  test do
    assert_equal "kander 2.0.0-beta.16", shell_output("#{bin}/kander version").strip
  end
end
