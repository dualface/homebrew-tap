class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-beta.19"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.19/kander-darwin-arm64.tar.gz"
      sha256 "e99046e282b2f00ce56fb4a2338178eb365834ee781265769d17f68a992ea670"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.19/kander-darwin-amd64.tar.gz"
      sha256 "c6d618e9dd8bcc2ad17b451febd2636e905d3c28048fc86bdd103e2100557c92"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.19/kander-linux-arm64.tar.gz"
      sha256 "dfeacaed88965b095b785ec6f7627c7afb60a29c8bc342c110657c4899fe203d"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.19/kander-linux-amd64.tar.gz"
      sha256 "4c1ee8f1fa8c3f804028781e814c5632ccd2fc2dcbe81970fd94c44f6936e95e"
    end
  end

  def install
    bin.install "kander"
  end

  test do
    assert_equal "kander 2.0.0-beta.19", shell_output("#{bin}/kander version").strip
  end
end
