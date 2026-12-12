class Ullage < Formula
  desc "Local daemon and CLI for AI subscription usage"
  homepage "https://github.com/dualface/ullage-cli"
  version "0.3.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dualface/ullage-cli/releases/download/v0.3.8/ullage-aarch64-apple-darwin.tar.gz"
      sha256 "483b295e5d8767dde8fc1e194c23528126ed1ad1004f69d082a86ff41a7fe3af"
    end
    on_intel do
      url "https://github.com/dualface/ullage-cli/releases/download/v0.3.8/ullage-x86_64-apple-darwin.tar.gz"
      sha256 "4d40d781c84add794c3123aa5f7289ca82c5179b102fe8d2abce9776982dc6bf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/ullage-cli/releases/download/v0.3.8/ullage-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "99d62b55623ac1824cbdac744d7b121f4f0c0dc7b49b80ef26232cda0a0ee6f0"
    end
    on_intel do
      url "https://github.com/dualface/ullage-cli/releases/download/v0.3.8/ullage-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5dc548801ff3325882f95ef6b26e7a454ddf0a4edc1bd31ae0ec92ff110dd53f"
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
