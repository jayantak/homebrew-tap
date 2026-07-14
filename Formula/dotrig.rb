class Dotrig < Formula
  desc "Workstation + agent control plane: canonical repo layout, Claude Code statusline, agent-shell token-hygiene hooks, AWS SSO helpers, and manifest-driven chezmoi symlink generation."
  homepage "https://github.com/jayantak/dotrig"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jayantak/dotrig/releases/download/v0.2.0/dotrig-aarch64-apple-darwin.tar.xz"
      sha256 "14e115973e95842c5b7d8fb87a69c5898f07704dfc72c8b2b8b399b73f6b6105"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jayantak/dotrig/releases/download/v0.2.0/dotrig-x86_64-apple-darwin.tar.xz"
      sha256 "df9dd6125d3801f65ba4ce49e3759e97bd85193ff655a804715bd1cbddc7d362"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/jayantak/dotrig/releases/download/v0.2.0/dotrig-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "5cfc96c0967deb7364517fa421d999cb20ca0bf4b011bbb7a3c779a01d6b78ea"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jayantak/dotrig/releases/download/v0.2.0/dotrig-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d604ee4d2a09d353c17f90c47788434adf7663cb759a085cdbf68a3a1002d6c7"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    bin.install "dotrig" if OS.mac? && Hardware::CPU.arm?
    bin.install "dotrig" if OS.mac? && Hardware::CPU.intel?
    bin.install "dotrig" if OS.linux? && Hardware::CPU.arm?
    bin.install "dotrig" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
