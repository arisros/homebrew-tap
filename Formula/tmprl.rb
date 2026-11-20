class Tmprl < Formula
  desc "Temporal TUI that takes you from a history event to the code behind it: workflows, histories, payloads and schedules from the terminal"
  homepage "https://github.com/arisros/tmprl"
  version "0.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/arisros/tmprl/releases/download/v0.5.0/tmprl-aarch64-apple-darwin.tar.xz"
      sha256 "1ff81dafba3cf5902aa357af42a9c7cdf8c97d0ed37302b70cd53c9dbe38803a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/arisros/tmprl/releases/download/v0.5.0/tmprl-x86_64-apple-darwin.tar.xz"
      sha256 "e5396ebd51460ceb9ad6102e72f7bcf9182c843b1dc750bb0230651e9af80ad2"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/arisros/tmprl/releases/download/v0.5.0/tmprl-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ad8a2d8b2882bb1965e45b64990649448f1e680d7a8670888f9fb14652472048"
    end
    if Hardware::CPU.intel?
      url "https://github.com/arisros/tmprl/releases/download/v0.5.0/tmprl-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ffb8545085500fdac7a1900bbb535eb17a9873e1ba6cfe6358ffbeb8e7f5bb30"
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
