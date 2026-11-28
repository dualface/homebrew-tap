class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-beta.4"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.4/kander-darwin-arm64.tar.gz"
      sha256 "e47d2ef3eea825fb353806934244c4e6c2e8ac43d4c747b3b47cdfbc9c6df964"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.4/kander-darwin-amd64.tar.gz"
      sha256 "b68057e8c47f84488e17c326aaf5b00dcef58aba9e0b9c6bc8b158825830acea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.4/kander-linux-arm64.tar.gz"
      sha256 "6bc265ad3b80ccd26a4ec297265d451f47a166eea1b6723684f6e5565fb3edc6"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-beta.4/kander-linux-amd64.tar.gz"
      sha256 "d7728b6806aa24494fab2b0ea0d4146531c604976691222c48eea3f08b427cad"
    end
  end

  def install
    bin.install "kander"
  end

  test do
    assert_equal "kander 2.0.0-beta.4", shell_output("#{bin}/kander version").strip
  end
end
