class AgyAccounts < Formula
  desc "Run Antigravity CLI (agy) under several accounts at once"
  homepage "https://github.com/dualface/agy-accounts"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dualface/agy-accounts/releases/download/v0.3.0/agy-accounts-aarch64-apple-darwin.tar.gz"
      sha256 "c48ed4a3092da134203a0b45c24b5130e3a5a9332627d26e19b7e5106310dadb"
    end
    on_intel do
      url "https://github.com/dualface/agy-accounts/releases/download/v0.3.0/agy-accounts-x86_64-apple-darwin.tar.gz"
      sha256 "d35690db7498155cf2c40f88a943fafde08da72dec27d9a9de409bbc02954ab8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/agy-accounts/releases/download/v0.3.0/agy-accounts-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fdd4d11caff9fc4709aade82a9ace27f49aae02952f3e888c9d2f6418bdff36d"
    end
    on_intel do
      url "https://github.com/dualface/agy-accounts/releases/download/v0.3.0/agy-accounts-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b8cb586a066ad81faaf0936168461d046b72d9147529103c3f7654e40a2fcda4"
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
