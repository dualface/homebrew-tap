class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-beta.29"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.29/kander-darwin-arm64.tar.gz"
      sha256 "6c437b02e9859c6228f06387c2f5d7bc9f4fb13790519c9f3d00e0455d6ad8d4"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.29/kander-darwin-amd64.tar.gz"
      sha256 "7b1fd839e9f66b1358df33d2432a77b52e4abe2fff1e9e5d9cd1c029bd6fdbbf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.29/kander-linux-arm64.tar.gz"
      sha256 "30d8afbf0b5f42a83ca0b284e1d6aaadd436f2ca2f33a7a3dc66571a7ab88dde"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.29/kander-linux-amd64.tar.gz"
      sha256 "de7776fe1b9122f529aa84d69db9030407f5fc8b1e19341fea68c16614c7473a"
    end
  end

  def install
    bin.install "kander"
  end

  test do
    assert_equal "kander 2.0.0-beta.29", shell_output("#{bin}/kander version").strip
  end
end
