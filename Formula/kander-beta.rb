class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-beta.17"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.17/kander-darwin-arm64.tar.gz"
      sha256 "852e1a9473c112b855089e3fb1541691eb4eed14d8e08a9a45bb4355aa0fa144"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.17/kander-darwin-amd64.tar.gz"
      sha256 "5571bc1f5b738ebb038ebd700e302746a65022baa5c42af5b884a8b459a51f5c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.17/kander-linux-arm64.tar.gz"
      sha256 "f23ef3a12a211211ebe57913c54fd66001a2a877a947e46ff8eb023e3110d247"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.17/kander-linux-amd64.tar.gz"
      sha256 "42a84f121a008f666a8b60dcbb98df3ccd642b84ba4c7713a6d71d41242af3c2"
    end
  end

  def install
    bin.install "kander"
  end

  test do
    assert_equal "kander 2.0.0-beta.17", shell_output("#{bin}/kander version").strip
  end
end
