class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-beta.27"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.27/kander-darwin-arm64.tar.gz"
      sha256 "6dd60b30f68a1c6f17cfad576f46f977f906fd65af08a2c20b6f00d6b7b3b2ab"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.27/kander-darwin-amd64.tar.gz"
      sha256 "cc4703c4e3e9b29e876d4de7527ea77b85bfd39284e84cc65021a16fa61332d2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.27/kander-linux-arm64.tar.gz"
      sha256 "c3195d4f33c6707dfe56a4d5d05d984937a914db6110b6b36aee38e359835f96"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.27/kander-linux-amd64.tar.gz"
      sha256 "5be947ff2fecc3c140528d30dfd6e6fa67faf0ed1b50090501aa6bccd6221754"
    end
  end

  def install
    bin.install "kander"
  end

  test do
    assert_equal "kander 2.0.0-beta.27", shell_output("#{bin}/kander version").strip
  end
end
