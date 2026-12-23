class Kander < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "1.6.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v1.6.6/kander-darwin-arm64.tar.gz"
      sha256 "6222061de0200be27f108ef0d2e7b43f47a76ce91c012bf697e52bc6279244ee"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v1.6.6/kander-darwin-amd64.tar.gz"
      sha256 "9b635ed634e800d134e4f5c534d20fa100a06c6e84c17a5634d78421f4827256"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v1.6.6/kander-linux-arm64.tar.gz"
      sha256 "4eee7f600edeac5aa71678420f5eb0b84ceadae3f70ef564480df509b9147067"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v1.6.6/kander-linux-amd64.tar.gz"
      sha256 "d33245268679d8c4251384a08e0c5834010d46f08ca9b8610ff6da8746fb4d65"
    end
  end

  def install
    bin.install "kander"
  end

  test do
    assert_equal "kander 1.6.6", shell_output("#{bin}/kander version").strip
  end
end
