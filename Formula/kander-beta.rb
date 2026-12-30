class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.8"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.8/kander-darwin-arm64.tar.gz"
      sha256 "a2ec80c8caa515efd0adc424c06ade40c6b790cd152a8007cbc65712592df543"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.8/kander-darwin-amd64.tar.gz"
      sha256 "80f600127831277f18900223f32f3409258e2bdcf19c414d49ed932d0761ef29"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.8/kander-linux-arm64.tar.gz"
      sha256 "58e12d0c6a926f820935ee263c2ac3d9025d51c3290f66a51fb59252913aeb6d"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.8/kander-linux-amd64.tar.gz"
      sha256 "d57b162ef16975a760656a412d85266cd4309a92e60c8692e14b7d4ba7f27680"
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
    assert_equal "kander 2.0.8", shell_output("#{bin}/kander version").strip
  end
end
