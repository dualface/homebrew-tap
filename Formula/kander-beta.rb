class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-beta.33"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.33/kander-darwin-arm64.tar.gz"
      sha256 "dbdcf0c0139cc70c3eba97e7a4ab24edcaf82dc14f13166a13a5f54399d88aa3"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.33/kander-darwin-amd64.tar.gz"
      sha256 "753d397561c1217f923e4d89ae556b7fbe7159de8bced47a177be1469d4d453f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.33/kander-linux-arm64.tar.gz"
      sha256 "1ec8112289f534ed0cb2943f7d729a9ec76ad2996459cc211ad62cc5890281f5"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.33/kander-linux-amd64.tar.gz"
      sha256 "36cf5c4de3244000cbea1f444b8ed855da213d18ba21635e368d14b9983556fa"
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
    assert_equal "kander 2.0.0-beta.33", shell_output("#{bin}/kander version").strip
  end
end
