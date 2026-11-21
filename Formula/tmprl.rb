class Tmprl < Formula
  desc "Temporal TUI: workflows, histories, payloads and schedules, and the code behind each event"
  homepage "https://github.com/arisros/tmprl"
  version "0.6.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/arisros/tmprl/releases/download/v0.6.0/tmprl-aarch64-apple-darwin.tar.xz"
      sha256 "b23bb751f5578bb7b4d4fe6746a898961dd4ae9aa35790f96c3233b94557cd4e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/arisros/tmprl/releases/download/v0.6.0/tmprl-x86_64-apple-darwin.tar.xz"
      sha256 "50b4be99ae3924b0676d2b47ded84694b476eb4fd472b75d07c3056b1504bc51"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/arisros/tmprl/releases/download/v0.6.0/tmprl-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "488f66590fd0784def871a060d75ea891ba9718e43719be191c62378ee75a980"
    end
    if Hardware::CPU.intel?
      url "https://github.com/arisros/tmprl/releases/download/v0.6.0/tmprl-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "73460a6224145182464c35328f710b30e302879724f5966c6cbd6871940ceace"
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
