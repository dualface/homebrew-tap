class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-beta.32"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.32/kander-darwin-arm64.tar.gz"
      sha256 "f46fcf0e9239680446eb5a7fb0ddb8b23b1f988dc8c2fb7b01dc176b349076ab"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.32/kander-darwin-amd64.tar.gz"
      sha256 "c54c24385d2cd437b3057fc32cbc74b6c96d4aad03f46a2fe8c1fbc9cca6d96b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.32/kander-linux-arm64.tar.gz"
      sha256 "904d12145a730a3b90ce573fb2b647ffe859ac2f913e8933586a372014702551"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.32/kander-linux-amd64.tar.gz"
      sha256 "2e02189e6cb94f445373952da9d00c1841697e0aa034d5e50babf8c579d24bf8"
    end
  end

  def install
    bin.install "kander"
  end

  test do
    assert_equal "kander 2.0.0-beta.32", shell_output("#{bin}/kander version").strip
  end
end
