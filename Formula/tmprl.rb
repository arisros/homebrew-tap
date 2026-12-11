class Tmprl < Formula
  desc "Temporal TUI: workflows, histories, payloads and schedules, and the code behind each event"
  homepage "https://github.com/arisros/tmprl"
  version "0.7.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/arisros/tmprl/releases/download/v0.7.0/tmprl-aarch64-apple-darwin.tar.xz"
      sha256 "0bc0d0a35de0b05aa4bdf3677ecf56d0064f21c561e5e1cf704ccac9f9bc64f4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/arisros/tmprl/releases/download/v0.7.0/tmprl-x86_64-apple-darwin.tar.xz"
      sha256 "5442b873517266a6c5661106a590d8e63d4278120f3adce6f29b60b06f9ea55e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/arisros/tmprl/releases/download/v0.7.0/tmprl-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "0af0426558a878082456aa2ce7541c347ce5d3b2e43cc2e20809aecb34679b8c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/arisros/tmprl/releases/download/v0.7.0/tmprl-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "3d3cc9f0c4d8313c968242a059e5a33de69c3b48e90c5ff83c5e0f7befe673b1"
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
      bin.install "tmprl"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "tmprl"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "tmprl"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "tmprl"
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
