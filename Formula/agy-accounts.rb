class AgyAccounts < Formula
  desc "Run Antigravity CLI (agy) under several accounts at once"
  homepage "https://github.com/dualface/agy-accounts"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dualface/agy-accounts/releases/download/v0.3.1/agy-accounts-aarch64-apple-darwin.tar.gz"
      sha256 "02d1843accd45c26f29ed38ecf3c4fe0c7fa7766914a60ae3c979039be4ddd67"
    end
    on_intel do
      url "https://github.com/dualface/agy-accounts/releases/download/v0.3.1/agy-accounts-x86_64-apple-darwin.tar.gz"
      sha256 "b5a0a7aab51a3dbe7a228c32ab542e2db73746b51e7c913444cdb57064e25b1a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/agy-accounts/releases/download/v0.3.1/agy-accounts-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "92c632fcae866899750821e0c5dc57002a3f3c2b471df5bdb36d42e7700a98c1"
    end
    on_intel do
      url "https://github.com/dualface/agy-accounts/releases/download/v0.3.1/agy-accounts-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c35e711ae1e7c9b27ce86ecb561567d9c1eacf76f70460045c694640c9bc74be"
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
