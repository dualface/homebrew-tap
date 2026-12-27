class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.3"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.3/kander-darwin-arm64.tar.gz"
      sha256 "51fe4bffd0e49c06f2d22cb5a9bc302cd5cc8f034e9c179d4ab95113fc2508de"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.3/kander-darwin-amd64.tar.gz"
      sha256 "f48a4de8fdce7a4bb930ba2287a74ef7431b1f50ef3dedeb3b3be3368f892936"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.3/kander-linux-arm64.tar.gz"
      sha256 "16c097fcf76fb07a5320e2801ddf12449d03653dd2e3a6ea3858134acec71c70"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.3/kander-linux-amd64.tar.gz"
      sha256 "98544cdb997943d8533b5d4ffe202947479c4ad9c06efa46f317d2a1b4329f75"
    end
  end

  def install
    if OS.mac?
      prefix.install "Kander.app"
      bin.install_symlink prefix/"Kander.app/Contents/MacOS/kander"
    else
      bin.install "kander"
    end
  end

  test do
    assert_equal "kander 2.0.3", shell_output("#{bin}/kander version").strip
  end
end
