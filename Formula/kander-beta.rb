class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-beta.6"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.6/kander-darwin-arm64.tar.gz"
      sha256 "277ea7425ad89fa5000493a06d2e5c4771ea471f7bcda411761a426fc24875e6"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.6/kander-darwin-amd64.tar.gz"
      sha256 "48b29eac46ee2f3c481e6b82784c50da8ed3e879d33a5c131280c51b2cd8ac1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.6/kander-linux-arm64.tar.gz"
      sha256 "8deaabfdf0b59d307693f94d2d71c794471dbc84e96361c25e2d0abf99f6955f"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.6/kander-linux-amd64.tar.gz"
      sha256 "d86cb86e254996f59b8fd9ca0ed6881af13d76fa555c0cf68b70d842e7b67e86"
    end
  end

  def install
    bin.install "kander"
  end

  test do
    assert_equal "kander 2.0.0-beta.6", shell_output("#{bin}/kander version").strip
  end
end
