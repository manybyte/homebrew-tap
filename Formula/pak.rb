class Pak < Formula
  desc "Package manager for retro C and assembly development"
  homepage "https://github.com/manybyte/pak"
  version "0.1.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/manybyte/pak/releases/download/v0.1.2/pak-0.1.2-macos-arm64.tar.xz"
      sha256 "aafc1f40be66465dd6e5a0c048831eaa78fb1219b475322d0b7b0114b15dd77a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/manybyte/pak/releases/download/v0.1.2/pak-0.1.2-macos-x64.tar.xz"
      sha256 "9907e798a187bedbaf523cb8b31310d93111847e54686f1044e0a5eb558f7737"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/manybyte/pak/releases/download/v0.1.2/pak-0.1.2-linux-arm64.tar.xz"
      sha256 "d1769d686214cb9e07f8eb75ff1ec0dd5509b47116e183870fdf055796a9e651"
    end
    if Hardware::CPU.intel?
      url "https://github.com/manybyte/pak/releases/download/v0.1.2/pak-0.1.2-linux-x64.tar.xz"
      sha256 "7113b156fe478ffa606b7e76d86156e8696bc4382835fc312b25b9e6ae9a0d8c"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {}
  }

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
      bin.install "pak"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "pak"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "pak"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "pak"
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
