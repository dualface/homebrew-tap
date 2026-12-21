class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-beta.28"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.28/kander-darwin-arm64.tar.gz"
      sha256 "3b3aeec644ef9a883c8afb72c8b1103fff03cb4db33e2910cc8dde08f9be673f"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.28/kander-darwin-amd64.tar.gz"
      sha256 "2cda2f0516f2f43aca92824217dad69399343425155adbeea392e21398b17c7e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.28/kander-linux-arm64.tar.gz"
      sha256 "831a547cf2e1f57323efe35fd9602092996b15a3b555542a7b1a5b21e3c49fe2"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.28/kander-linux-amd64.tar.gz"
      sha256 "b77df5ba6536a06866f40c048b377011702668564d9f264ccbb7191ad79a56c0"
    end
  end

  def install
    bin.install "kander"
  end

  test do
    assert_equal "kander 2.0.0-beta.28", shell_output("#{bin}/kander version").strip
  end
end
