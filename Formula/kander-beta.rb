class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-beta.14"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.14/kander-darwin-arm64.tar.gz"
      sha256 "612317456cbc2ad0dfc5f712bfe79c9e8ddc00ad9b19aa067f97da3ff633ead9"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.14/kander-darwin-amd64.tar.gz"
      sha256 "6dc2ac0d718212b6c7b920afb3f3c82f581ae2a149a9d5beae8c1c337f06767e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.14/kander-linux-arm64.tar.gz"
      sha256 "1e1a056bf86ec0e46b8af0a7c0e041f795e88c845f60a2a26ce6736856966195"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.14/kander-linux-amd64.tar.gz"
      sha256 "0f4e680f6220320f8523b864171bcb33d69c4aa34cc44be3377f782dcebac5e6"
    end
  end

  def install
    bin.install "kander"
  end

  test do
    assert_equal "kander 2.0.0-beta.14", shell_output("#{bin}/kander version").strip
  end
end
