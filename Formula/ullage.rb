class Ullage < Formula
  desc "Local daemon and CLI for AI subscription usage"
  homepage "https://github.com/dualface/ullage-cli"
  version "0.3.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dualface/ullage-cli/releases/download/v0.3.6/ullage-aarch64-apple-darwin.tar.gz"
      sha256 "bf632841d2bc11b3742f18905c55f247b6f70e644381dd96b0af9222729e1b6f"
    end
    on_intel do
      url "https://github.com/dualface/ullage-cli/releases/download/v0.3.6/ullage-x86_64-apple-darwin.tar.gz"
      sha256 "8be9bd07043e3b6cae69729c371ea4106f8c29d599a75e2663f9a412237f5069"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/ullage-cli/releases/download/v0.3.6/ullage-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c939b376f6218fca85b4d6bf2f549d3f28d34d5c9dc190bcd35892321eab9618"
    end
    on_intel do
      url "https://github.com/dualface/ullage-cli/releases/download/v0.3.6/ullage-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6833713cf684b5bcf293df18acf8d8e0a4db57d3d8a79e9c59ba2e06ee3223bb"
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
