class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-beta.11"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.11/kander-darwin-arm64.tar.gz"
      sha256 "539948178d0454e4dd5ffa8d06b397545808d86adf070d3dca52c084b406ae1b"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.11/kander-darwin-amd64.tar.gz"
      sha256 "7547ab6cfb61fbe4b27f829e29afd5eec6ece467fad50a19d7f749facc4ad975"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.11/kander-linux-arm64.tar.gz"
      sha256 "d391173fcc1b14f11d4f33539aae1ab3a3a03ba3f1809a0a4691fe67c0baf8b4"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.11/kander-linux-amd64.tar.gz"
      sha256 "f6e9df255573cef3f58fcb6f120ac0b78ab4941116d81723f026be4cfcb10749"
    end
  end

  def install
    bin.install "kander"
  end

  test do
    assert_equal "kander 2.0.0-beta.11", shell_output("#{bin}/kander version").strip
  end
end
