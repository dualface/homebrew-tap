class Kander < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "1.6.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v1.6.4/kander-darwin-arm64.tar.gz"
      sha256 "545db1472926de72c089c20819b8588a300d6bc3dbd6624ad133a934fdb507a7"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v1.6.4/kander-darwin-amd64.tar.gz"
      sha256 "3ac07a89033de8ccc83cfc4cb08ef4fa4b6c87fab1b7920c5254d63b9ea966fa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v1.6.4/kander-linux-arm64.tar.gz"
      sha256 "634f63c04948f2012e7659c266abf2c0edd4be1e3593f20b3e9598482009db65"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v1.6.4/kander-linux-amd64.tar.gz"
      sha256 "f60a3dac16c6f1ccccf1bf71a2bb2a98a608cb4d525bb7d2db177d20dcfd902a"
    end
  end

  def install
    bin.install "kander"
  end

  test do
    assert_equal "kander 1.6.4", shell_output("#{bin}/kander version").strip
  end
end
