class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.7"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.7/kander-darwin-arm64.tar.gz"
      sha256 "f424909a75d49b9dcd59927da1f7d70daab74e4702578576881e168698605020"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.7/kander-darwin-amd64.tar.gz"
      sha256 "89367b7c04dfda0129b574fe86ac2f187515990f17095f8e2f5c4cf8fafae369"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.7/kander-linux-arm64.tar.gz"
      sha256 "41c2283db1726fbc5528b3979e1793f60057917adc73fad1a9ee38cbb13663c7"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.7/kander-linux-amd64.tar.gz"
      sha256 "aa0daf1c88de1b5d9291882738a7ac85ac4b407082bb679d07b484a597850be9"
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
    assert_equal "kander 2.0.7", shell_output("#{bin}/kander version").strip
  end
end
