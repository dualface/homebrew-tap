class Ullage < Formula
  desc "Local daemon and CLI for AI subscription usage"
  homepage "https://github.com/dualface/ullage-cli"
  version "0.3.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dualface/ullage-cli/releases/download/v0.3.7/ullage-aarch64-apple-darwin.tar.gz"
      sha256 "57dc8f91769b8920b3b636716d78feeac48d09a7bdfed2c75ff92a10cb0e28ce"
    end
    on_intel do
      url "https://github.com/dualface/ullage-cli/releases/download/v0.3.7/ullage-x86_64-apple-darwin.tar.gz"
      sha256 "f79705c09381dae15be910abf6de776bf33b096e4361cd04ab049b4a06be0ac5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/ullage-cli/releases/download/v0.3.7/ullage-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "35d9b2f2103add51c50ef540b9ab0257d61ab49e40bcaac8ee74eef02b0da629"
    end
    on_intel do
      url "https://github.com/dualface/ullage-cli/releases/download/v0.3.7/ullage-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "56cc9cee8d9187556edd281706407fcd01c71ca172fc024a9f1b7138589cd8db"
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
