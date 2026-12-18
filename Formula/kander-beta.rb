class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-beta.21"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.21/kander-darwin-arm64.tar.gz"
      sha256 "71ca34b78e8443f58a9cede9f2ff6aacdf7d9b365390f2db74c85a6ba624a139"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.21/kander-darwin-amd64.tar.gz"
      sha256 "13cc1abade259904055e038a9fe592328155a3fcd5a0f4f3b530ffa966654f6a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.21/kander-linux-arm64.tar.gz"
      sha256 "d3c6db9981d4cc7bf97d2adfce4d5f836a98289ed29c00dc51220980f17d655c"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.21/kander-linux-amd64.tar.gz"
      sha256 "3a588c126dcbacfbb1199297060561582e0cf72ea41835ac41d1b2f1310588b2"
    end
  end

  def install
    bin.install "kander"
  end

  test do
    assert_equal "kander 2.0.0-beta.21", shell_output("#{bin}/kander version").strip
  end
end
