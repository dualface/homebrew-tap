class Ullage < Formula
  desc "Local daemon and CLI for AI subscription usage"
  homepage "https://github.com/dualface/ullage-cli"
  version "0.3.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dualface/ullage-cli/releases/download/v0.3.9/ullage-aarch64-apple-darwin.tar.gz"
      sha256 "9362b83e69e8a830a4f9a474e310fd567fff98ce953c2be28684a6e6644f3759"
    end
    on_intel do
      url "https://github.com/dualface/ullage-cli/releases/download/v0.3.9/ullage-x86_64-apple-darwin.tar.gz"
      sha256 "badf8f41aea74a4bd792b06f19c7871a0636fc194bdc3981195b0a22759e7a87"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/ullage-cli/releases/download/v0.3.9/ullage-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ff60f288a0904e597fbcb2ed713327d85f08ed6f29c04eff641012755d489745"
    end
    on_intel do
      url "https://github.com/dualface/ullage-cli/releases/download/v0.3.9/ullage-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3b70b35d77dfeffeb160c6b1566503cd4f17cddb9b79c5e1268caf85abbb7289"
    end
  end

  def install
    bin.install "ullage"
  end

  post_install_steps do
    # Stop first so an upgrade bootstraps the new Cellar keg. kickstart of a
    # still-loaded job would keep the previous ProgramArguments.
    # must_succeed: false and print_stderr: false together are the declarative
    # quiet_system: a missing GUI session or systemd user bus must not fail
    # brew install nor spam the daemon's stderr. The steps DSL has no
    # ohai/conditional opoo, so caveats carry the recovery hint.
    run "ullage", args: ["daemon", "stop"], base: :bin, must_succeed: false, print_stderr: false
    run "ullage", args: ["daemon", "install"], base: :bin, must_succeed: false, print_stderr: false
    run "ullage", args: ["daemon", "start"], base: :bin, must_succeed: false, print_stderr: false
  end

  def caveats
    <<~EOS
      brew install and brew upgrade install and start the user-level daemon.
      After an upgrade they pin the new Cellar keg path. If that step was
      skipped, run:
        ullage daemon install
    EOS
  end

  test do
    assert_match "ullage #{version}", shell_output("#{bin}/ullage --version")
  end
end
