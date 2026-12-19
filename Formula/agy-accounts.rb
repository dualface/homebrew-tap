class AgyAccounts < Formula
  desc "Run Antigravity CLI (agy) under several accounts at once"
  homepage "https://github.com/dualface/agy-accounts"
  version "0.2.0"
  license "MIT"

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/dualface/agy-accounts/releases/download/v0.2.0/agy-accounts-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2274eb1a2f6f4b5f7a060055d7a780fdbbfe185935341995b35ae6485b1a55e9"
    end
    on_intel do
      url "https://github.com/dualface/agy-accounts/releases/download/v0.2.0/agy-accounts-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a2ba0525eac775ab1e2b2f89df0880a1e1b37975760db5dfe459bd5642284142"
    end
  end

  def install
    bin.install "agy-accounts"
    libexec.install "agy-mount"
    bin.install_symlink "agy-accounts" => "agy-1"
    bin.install_symlink "agy-accounts" => "agy-2"
    bin.install_symlink "agy-accounts" => "agy-3"
    bin.install_symlink "agy-accounts" => "agyc"
  end

  def caveats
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
