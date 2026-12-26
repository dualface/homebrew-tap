class Kander < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0/kander-darwin-arm64.tar.gz"
      sha256 "cf085d534eebb13f92320e653a1378c2d83eb244aa51dbac0f6dafb1193cf200"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0/kander-darwin-amd64.tar.gz"
      sha256 "611ee2a824ecc80369aa9da41308f5bbff33973f51ea9b3886b6d764b367efdb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0/kander-linux-arm64.tar.gz"
      sha256 "e907fef1af9e2fe693f0951e0f989622a83a70e831c1785990e992d4cc784103"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0/kander-linux-amd64.tar.gz"
      sha256 "aa0298b5bc442f696c27946b85d16c55f99b44514c0bc16cb4cb54aa0dc52a5b"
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
    assert_equal "kander 2.0.0", shell_output("#{bin}/kander version").strip
  end
end
