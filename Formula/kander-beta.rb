class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-beta.26"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.26/kander-darwin-arm64.tar.gz"
      sha256 "fa93f71c28a07acaa7f26042e5ba9fbd141b0ec7856500ed536704c82bb2eb87"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.26/kander-darwin-amd64.tar.gz"
      sha256 "8e7adeff24ecdbc56f9de07345e2012c8e56a2fa7012c0c197b164e871e44366"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.26/kander-linux-arm64.tar.gz"
      sha256 "2ad941d2a2c26b742156ddd92ddaa1ff255158c3986a26ca2f9d4709eafdbb71"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.26/kander-linux-amd64.tar.gz"
      sha256 "256b126a2d18a5f822e2ce71d566abc9e571eca4ec90eec443a04ef7251eec9b"
    end
  end

  def install
    bin.install "kander"
  end

  test do
    assert_equal "kander 2.0.0-beta.26", shell_output("#{bin}/kander version").strip
  end
end
