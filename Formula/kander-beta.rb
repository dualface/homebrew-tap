class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-beta.9"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.9/kander-darwin-arm64.tar.gz"
      sha256 "729a3127050b6885d9e2ada2374e2d4b4f9a926597dab6e9a8d45d1871ca4692"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.9/kander-darwin-amd64.tar.gz"
      sha256 "d8479f04765b938f5afc4115fa4a9848b1498271d1df158b4729964e88e685b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.9/kander-linux-arm64.tar.gz"
      sha256 "6cde6b6f47da32b62cf059eedfd0ef6a2bae2d89334decff41a470cac6c3f2fb"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.9/kander-linux-amd64.tar.gz"
      sha256 "bec36da1030c162e6353102d42d7d8b2831b1a968fc0cc3f8a6d966728b93b3a"
    end
  end

  def install
    bin.install "kander"
  end

  test do
    assert_equal "kander 2.0.0-beta.9", shell_output("#{bin}/kander version").strip
  end
end
