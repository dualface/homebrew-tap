class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-rc.4"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-rc.4/kander-darwin-arm64.tar.gz"
      sha256 "68b8f125d6c985f2493d33ee09a3a2e8e4c8c1c69076ffd3fb3c5476f513b111"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-rc.4/kander-darwin-amd64.tar.gz"
      sha256 "7980e974046cc31ab283ba43e454addd72e3e5b0c118050be00fcc8d4dc103c7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-rc.4/kander-linux-arm64.tar.gz"
      sha256 "56b00f02421a1705cfac479fd4909f4cdea3d4a6aa26805e14f15e9e0dfd1434"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-rc.4/kander-linux-amd64.tar.gz"
      sha256 "33d24c4b805d7c51baef23c62a0bccf57c8249814b7da490bbc3446b46f69d58"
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
    assert_equal "kander 2.0.0-rc.4", shell_output("#{bin}/kander version").strip
  end
end
