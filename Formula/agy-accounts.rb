class AgyAccounts < Formula
  desc "Run Antigravity CLI (agy) under several accounts at once"
  homepage "https://github.com/dualface/agy-accounts"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dualface/agy-accounts/releases/download/v0.4.1/agy-accounts-aarch64-apple-darwin.tar.gz"
      sha256 "ab3229dba1fc3199fbd581516f981f5c7ef606cb610d7ddbba6852e65af8b90d"
    end
    on_intel do
      url "https://github.com/dualface/agy-accounts/releases/download/v0.4.1/agy-accounts-x86_64-apple-darwin.tar.gz"
      sha256 "872a317cf93400760579c1c7adb328c64cb44ca426b8bd74e6c3ced4a459447f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/agy-accounts/releases/download/v0.4.1/agy-accounts-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7d547ad36afdf0086f7f4a1b12e8c95c89ac2c4ba98fe2e464d65b2f94ecce19"
    end
    on_intel do
      url "https://github.com/dualface/agy-accounts/releases/download/v0.4.1/agy-accounts-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8ef1044b9b93e89195e24fb3c8268d9300913c74fbcaa5bf03fc0cbab0c255e4"
    end
  end

  def install
    bin.install "agy-accounts"
    libexec.install "agy-mount" if OS.linux?
    bin.install_symlink "agy-accounts" => "agy-1"
    bin.install_symlink "agy-accounts" => "agy-2"
    bin.install_symlink "agy-accounts" => "agy-3"
    bin.install_symlink "agy-accounts" => "agyc"
  end

  def caveats
    if OS.mac?
      return <<~EOS
        Install Antigravity CLI (agy) separately. Sign in once per account with
        agy-1 login and agy-2 login. macOS profile support is experimental.
        Compatible upgrades keep sessions running. Check agy-accounts status.
        For older or incompatible daemons, wait for sessions to finish and run
        agy-accounts stop once. The next launch starts the new daemon.
      EOS
    end

    <<~EOS
      agy-accounts requires Linux 5.6+, fusermount3 (fuse3), acl (setfacl),
      libcap2-bin (setcap), and a local agy installation.

      Install (or refresh after `brew upgrade`) the privileged mount helper
      as your normal user:
        agy-accounts install-helper

      Before uninstalling, remove the mount helper with:
        agy-accounts uninstall-helper

      Default links agy-1..agy-3 and agyc are installed in #{HOMEBREW_PREFIX}/bin.
      To add more account links, run:
        agy-accounts link --count 5
    EOS
  end

  test do
    assert_match "agy-accounts #{version}", shell_output("#{bin}/agy-accounts --version")
    %w[agy-1 agy-2 agy-3 agyc].each do |cmd|
      assert_predicate bin/cmd, :symlink?
    end
  end
end
