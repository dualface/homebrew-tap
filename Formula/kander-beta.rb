class KanderBeta < Formula
  desc "Kanban orchestration for multiple AI agents"
  homepage "https://github.com/dualface/kander"
  version "2.0.0-rc.5"
  license "MIT"
  conflicts_with "kander", because: "both install a kander executable"

  on_macos do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-rc.5/kander-darwin-arm64.tar.gz"
      sha256 "7906a5c2a81e0cd635b031fb88916b312d2b232b0d5efa831199139cf0acaeaa"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-rc.5/kander-darwin-amd64.tar.gz"
      sha256 "c9fb16f017df959ac91a0fa549d5a09287eb6c7eec77cdae8bde7bacc792e97d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-rc.5/kander-linux-arm64.tar.gz"
      sha256 "27a1b2cc4714de1da8f758c11c6511a172f371d44c1c7853d4555316f7af5f8b"
    end
    on_intel do
      url "https://github.com/dualface/kander/releases/download/v2.0.0-rc.5/kander-linux-amd64.tar.gz"
      sha256 "f07fbba6a33e790e9b99d18655a8b7dd5feda9c3665f8adaf83760e7c8383821"
    end
  end

  def install
    if OS.mac?
      prefix.install "Kander.app"
      bin.install_symlink prefix/"Kander.app/Contents/MacOS/kander"
    else
      bin.install "kander"
    end
  end

  test do
    assert_equal "kander 2.0.0-rc.5", shell_output("#{bin}/kander version").strip
  end
end
