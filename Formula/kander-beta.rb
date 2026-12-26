class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-rc.6"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-rc.6/kander-darwin-arm64.tar.gz"
      sha256 "42f0e0dc5e3d7964bdf1e232bde795468d8fb4fd14a611d6784070ed869d3b31"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-rc.6/kander-darwin-amd64.tar.gz"
      sha256 "92ad28f0957bcc94fbdb22ccca6e047f23a8dd1042549768c7bc10b0028c784b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-rc.6/kander-linux-arm64.tar.gz"
      sha256 "9e6f3d85eb5992f78b13409c201888ab6c97f651ecbc8ecc5cb5efb38e0d7a28"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-rc.6/kander-linux-amd64.tar.gz"
      sha256 "8eade36385815ab8f780329d6323d373592a5085f0890cdb9a15e255f304c74c"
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
    assert_equal "kander 2.0.0-rc.6", shell_output("#{bin}/kander version").strip
  end
end
