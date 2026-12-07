class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-beta.13"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.13/kander-darwin-arm64.tar.gz"
      sha256 "0c8cb3e982dc4c0b365014902ebf7cfa093282a1aa57e2600549c5d712f2d20a"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.13/kander-darwin-amd64.tar.gz"
      sha256 "761c0cb259bd156894b938391e4f41b1d295151e4584b5b2a15f402bde5c5cac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.13/kander-linux-arm64.tar.gz"
      sha256 "03e36d9b78655e6c9da6f1f9d553afc768099fb6c41e9c0e2a10afac8419db43"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.13/kander-linux-amd64.tar.gz"
      sha256 "de96fa098bdf1660e28e03b9a75f0a4399534ed5656d5388bbc70cb55f084363"
    end
  end

  def install
    bin.install "kander"
  end

  test do
    assert_equal "kander 2.0.0-beta.13", shell_output("#{bin}/kander version").strip
  end
end
