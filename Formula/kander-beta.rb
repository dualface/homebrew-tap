class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-beta.22"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.22/kander-darwin-arm64.tar.gz"
      sha256 "0044e62b5a9657b4856c9b32aa10602a4a987a9329d47988d00fd7dce2c702ec"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.22/kander-darwin-amd64.tar.gz"
      sha256 "63d7a22b195242c741179b5202e9b6c74e359e4d4d78f5ea9ff8165da6949480"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.22/kander-linux-arm64.tar.gz"
      sha256 "972dd5a8dc068b7cb11ec66ade7ab7b3192318d97f9d75cd06d2e24fd5d75ffc"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.22/kander-linux-amd64.tar.gz"
      sha256 "0748e241f4a1a0b6bcfeb05374a40969340469193bc4e52afb89f2b907a32cb9"
    end
  end

  def install
    bin.install "kander"
  end

  test do
    assert_equal "kander 2.0.0-beta.22", shell_output("#{bin}/kander version").strip
  end
end
