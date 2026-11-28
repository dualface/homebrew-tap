class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-beta.5"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.5/kander-darwin-arm64.tar.gz"
      sha256 "b6569c879bb7abe1848ee0b85e8dd2e052dabf9e1afc6c98334f6a826a102c84"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.5/kander-darwin-amd64.tar.gz"
      sha256 "a5538af61f44fc67402e7d0ace272c8e8f0008892446d97fa85a8fae88ec858e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.5/kander-linux-arm64.tar.gz"
      sha256 "2f6993178d59f742c677474ff6325c79dd52a9a613bcb53a5bdd4f397ac40092"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.5/kander-linux-amd64.tar.gz"
      sha256 "5c5c250b3d0ab045fbbcb859162d54129accee9c33434ab940909fdd96513ac8"
    end
  end

  def install
    bin.install "kander"
  end

  test do
    assert_equal "kander 2.0.0-beta.5", shell_output("#{bin}/kander version").strip
  end
end
