class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.1.2"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.1.2/kander-darwin-arm64.tar.gz"
      sha256 "c17f7e2235cf88c55384ed0708a3f9ac96d9501f952bd44deea29477a7c6c879"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.1.2/kander-darwin-amd64.tar.gz"
      sha256 "5da5afefa12864084a10183e762624faf76765f2aa42886c5ae6a603f51d1251"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.1.2/kander-linux-arm64.tar.gz"
      sha256 "2712018683b1f7e146cac806d21f36878bb465f66e15b923ddcbeed3438b6c8c"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.1.2/kander-linux-amd64.tar.gz"
      sha256 "ffc5cf6b0ddae184c2b55e8d45b93d86d3bb27e4298efb5ae62c4d0623b3bbaf"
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
    assert_equal "kander 2.1.2", shell_output("#{bin}/kander version").strip
  end
end
