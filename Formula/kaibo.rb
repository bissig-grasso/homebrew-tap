class Kaibo < Formula
  desc "kaibo: a typed CLI interface to a git-backed markdown knowledge corpus, for AI coding agents."
  homepage "https://github.com/bissig-grasso/kaibo"
  version "0.5.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bissig-grasso/kaibo/releases/download/v0.5.1/kaibo-aarch64-apple-darwin.tar.xz"
      sha256 "4aa400e532f932980e3e8f95034beba04b7bc40b968523adc0624dfb36970ff5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bissig-grasso/kaibo/releases/download/v0.5.1/kaibo-x86_64-apple-darwin.tar.xz"
      sha256 "aba9b8c9a914ba1833314fc2b80030dbb3bdb1874b6fdf19f6ca349b073315f5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bissig-grasso/kaibo/releases/download/v0.5.1/kaibo-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "61d6b111ec4222f9024105a2d5e09f1221687651f0f43fe4f92ad1ea901cd8f2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bissig-grasso/kaibo/releases/download/v0.5.1/kaibo-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ebaed7d79e7f97a342696c8a586103b3453203c804ea1a53a5265d88fffa2757"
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
    if OS.mac? && Hardware::CPU.arm?
      bin.install "kaibo"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "kaibo"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "kaibo"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "kaibo"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
