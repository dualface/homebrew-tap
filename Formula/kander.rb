class Kander < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.1/kander-darwin-arm64.tar.gz"
      sha256 "7ab519e04ed9bbec7aad03241e405525057783e7df6488dbb223e30d65ebf3c6"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.1/kander-darwin-amd64.tar.gz"
      sha256 "3885fa5c64d1cce5079073d951012bfc411f44b36c5f67cc8fd396390f1fde59"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.1/kander-linux-arm64.tar.gz"
      sha256 "2f56d7289d3cf2bbc8ddecab3023042c9d7672ce3d487c236ae6309b23837f70"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.1/kander-linux-amd64.tar.gz"
      sha256 "6984f2407a9077bd2e2a4160aa675a68963675ae10f159058ea26cbf93b677d1"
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
    assert_equal "kander 2.0.1", shell_output("#{bin}/kander version").strip
  end
end
