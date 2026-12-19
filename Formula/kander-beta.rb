class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-beta.23"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.23/kander-darwin-arm64.tar.gz"
      sha256 "30541dbe4fdd834c3b8f76c4b7c29c7213e36f1fb7919ec8dc748854e7466c20"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.23/kander-darwin-amd64.tar.gz"
      sha256 "535e7d41b5f59a277a5c6a6a4783eade548eb12826b5ea0bb4019845e8dc3eba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.23/kander-linux-arm64.tar.gz"
      sha256 "eec1201c5743ff6ca383c0098d49b177048ad9da6865ffbb7d5aeded0acb6739"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.23/kander-linux-amd64.tar.gz"
      sha256 "97f7ff5f08f8a30a07134a7eecbfdd52cae566751562348b8fc4979368c584f6"
    end
  end

  def install
    bin.install "kander"
  end

  test do
    assert_equal "kander 2.0.0-beta.23", shell_output("#{bin}/kander version").strip
  end
end
