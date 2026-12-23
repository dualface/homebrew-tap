class AgyAccounts < Formula
  desc "Run Antigravity CLI (agy) under several accounts at once"
  homepage "https://github.com/dualface/agy-accounts"
  version "0.3.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dualface/agy-accounts/releases/download/v0.3.2/agy-accounts-aarch64-apple-darwin.tar.gz"
      sha256 "841b7e042042db84b115921ba6721189fe804d1df02c4edeec6e60c47436a863"
    end
    on_intel do
      url "https://github.com/dualface/agy-accounts/releases/download/v0.3.2/agy-accounts-x86_64-apple-darwin.tar.gz"
      sha256 "8b4f0b07c451eb810cb7f3c379dfbd9ed939ef5882ed54ab97825fabd8eac6e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dualface/agy-accounts/releases/download/v0.3.2/agy-accounts-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a182ba41ad051a03755985dcf4a92aa9789382a78090d8525623e54247428cfc"
    end
    on_intel do
      url "https://github.com/dualface/agy-accounts/releases/download/v0.3.2/agy-accounts-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b2c2c67e31080cefff024fb2e87be10acc5dcbd4da73f1e8ca507b642522a86e"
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
