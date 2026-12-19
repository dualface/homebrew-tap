class AgyAccounts < Formula
  desc "Run Antigravity CLI (agy) under several accounts at once"
  homepage "https://github.com/dualface/agy-accounts"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dualface/agy-accounts/releases/download/v0.2.1/agy-accounts-aarch64-apple-darwin.tar.gz"
      sha256 "0dd9a8295aa165c02bd5114870bc20a641d918bdb5a9d5981d3cc62fef26c2b0"
    end
    on_intel do
      url "https://github.com/dualface/agy-accounts/releases/download/v0.2.1/agy-accounts-x86_64-apple-darwin.tar.gz"
      sha256 "cb0285a927e0d45316a6959cc8334d25b534346dc1561aeb91c5712cfa2525cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/agy-accounts/releases/download/v0.2.1/agy-accounts-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6ad5230b2b94e474d16de4cd66e2c042d3baa8a04d79cec94c8a1ecd16ad0354"
    end
    on_intel do
      url "https://github.com/dualface/agy-accounts/releases/download/v0.2.1/agy-accounts-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4885dad3d45e8c4026999086eb029d9f8aa170efa53aa15e9c73d215f460d48e"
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
