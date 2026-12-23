class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-rc.1"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-rc.1/kander-darwin-arm64.tar.gz"
      sha256 "5c40e80ea5e10f27594b6bf049e4e308e483f2e4ea0a19e3257c0d4528ff9360"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-rc.1/kander-darwin-amd64.tar.gz"
      sha256 "665c4ef5d460d08186716cdbc413cfdcd3ba2e02173c108a247514d09f34a1ad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-rc.1/kander-linux-arm64.tar.gz"
      sha256 "daa084b12835b8882ed9f597afe6ca3c5fc96bd1577f9a6aa55aafec6852fbe7"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-rc.1/kander-linux-amd64.tar.gz"
      sha256 "322e12a2d985426a497a32cb7f766871dbf4ee4f9acf854bacca61c4606b542c"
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
    assert_equal "kander 2.0.0-rc.1", shell_output("#{bin}/kander version").strip
  end
end
