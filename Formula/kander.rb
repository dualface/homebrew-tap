class Kander < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.2/kander-darwin-arm64.tar.gz"
      sha256 "10e5af11b19a79d06ff5702f0962c6f6d8f9e628b28bca2260e66dd6943eda9b"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.2/kander-darwin-amd64.tar.gz"
      sha256 "0e7df3746db61b057f86140940e70f664b5ff9e743909c57214c6b428ac4825d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.2/kander-linux-arm64.tar.gz"
      sha256 "413216ec00c6e28a37073ce563a3489a8f80ef51837b65453d711a1b40b04a16"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.2/kander-linux-amd64.tar.gz"
      sha256 "3135d65f383f3a00c048dcb248a768972269628dc9304ca0a1449e861946ca75"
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
    assert_equal "kander 2.0.2", shell_output("#{bin}/kander version").strip
  end
end
