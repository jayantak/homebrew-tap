class Dotrig < Formula
  desc "Workstation + agent control plane: canonical repo layout, Claude Code statusline, agent-shell token-hygiene hooks, AWS SSO helpers, and manifest-driven chezmoi symlink generation."
  homepage "https://github.com/jayantak/dotrig"
  version "0.1.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jayantak/dotrig/releases/download/v0.1.2/dotrig-aarch64-apple-darwin.tar.xz"
      sha256 "23d6fd3830f8f2d7d9a0016e618d170e0e843fa5cb407d00a0743f12b3e7a188"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jayantak/dotrig/releases/download/v0.1.2/dotrig-x86_64-apple-darwin.tar.xz"
      sha256 "8ce2edae09fda9d16215906f237dbaf96d40b3a52ff9b8e97dd6e729425f69ca"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/jayantak/dotrig/releases/download/v0.1.2/dotrig-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "52579e1813af1104fd619fd45019f33800f0311b6919ddd349828dd712036123"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jayantak/dotrig/releases/download/v0.1.2/dotrig-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c3d4600302afa66174450712ef7b71cac5ffed5d6afb397a6433b31b48e312c4"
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
