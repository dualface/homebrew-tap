class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-beta.7"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.7/kander-darwin-arm64.tar.gz"
      sha256 "a29968ea2152010e9411318e9f80fcbc886fbf2939e4d2e8dbcbcf06ef8bf66f"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.7/kander-darwin-amd64.tar.gz"
      sha256 "a3ef633721451c83f0b209639b3d6db3b8e529ba1030f5bcd489a2d22c7a8e34"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.7/kander-linux-arm64.tar.gz"
      sha256 "c10b1516ef16761d5bf96d9ecf6da940b372622b2434368697cf1d1780b51a54"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.7/kander-linux-amd64.tar.gz"
      sha256 "b7aee13e01b091efb098971ae7a2fb2ae9fff6fd17fa47f464d1dbda55a62f33"
    end
  end

  def install
    bin.install "kander"
  end

  test do
    assert_equal "kander 2.0.0-beta.7", shell_output("#{bin}/kander version").strip
  end
end
