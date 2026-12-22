class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-beta.31"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.31/kander-darwin-arm64.tar.gz"
      sha256 "3e20fc4b3136596a0715ebf11e9893694cea1abadab68bf6c50e3c5e1f18dc77"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.31/kander-darwin-amd64.tar.gz"
      sha256 "fbbb698042ac680aeffcfc3195990b96056bb9e6a53d45a40ebb984be41a8dee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.31/kander-linux-arm64.tar.gz"
      sha256 "c7520d8467f660a5f76c06606ff49c1b876aed7449a3ac6381dc96c15f229687"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.31/kander-linux-amd64.tar.gz"
      sha256 "a36834c6d1ec1e2d992c756c5385c2d95604037078dfd8b79fb4de006b590113"
    end
  end

  def install
    bin.install "kander"
  end

  test do
    assert_equal "kander 2.0.0-beta.31", shell_output("#{bin}/kander version").strip
  end
end
