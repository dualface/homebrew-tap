class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-beta.25"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.25/kander-darwin-arm64.tar.gz"
      sha256 "0c45143f9f4534cf32094ce309b498afd09df409a93bc3c5a610478aeacf4b31"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.25/kander-darwin-amd64.tar.gz"
      sha256 "f7cc4c45fa070fa5f3102ed4d5cb1cc3c3d53909538143c5721346c4da33f6e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.25/kander-linux-arm64.tar.gz"
      sha256 "14fd6d453746de1695630a342270691c479752531582e80e1854d7070acfff13"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.25/kander-linux-amd64.tar.gz"
      sha256 "c5798b308a23062f01fdc8983836eee261466fa71dbfa20c6a46e7f2406b3ebc"
    end
  end

  def install
    bin.install "kander"
  end

  test do
    assert_equal "kander 2.0.0-beta.25", shell_output("#{bin}/kander version").strip
  end
end
