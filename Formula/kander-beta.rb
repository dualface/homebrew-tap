class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-beta.30"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.30/kander-darwin-arm64.tar.gz"
      sha256 "b8d3ba406c42f849b2e112839cdc998fca72ae2a53c4321cc59325075d3fd066"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.30/kander-darwin-amd64.tar.gz"
      sha256 "8e0f68315b6e66fa00f50cc1a77fd9393647df43f46123d41553f05f6681f0ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.30/kander-linux-arm64.tar.gz"
      sha256 "7be9652fe766d4f5069250e2a11ab534d9368460a9b993bb013e9bd17184dcf7"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.30/kander-linux-amd64.tar.gz"
      sha256 "99c7acb1e8571cb4b8f6212de5977dcc2947308adfe8492ed40dbfdaebf9d79c"
    end
  end

  def install
    bin.install "kander"
  end

  test do
    assert_equal "kander 2.0.0-beta.30", shell_output("#{bin}/kander version").strip
  end
end
