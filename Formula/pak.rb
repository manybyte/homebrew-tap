class Pak < Formula
  desc "Package manager for retro C and assembly development"
  homepage "https://github.com/manybyte/pak"
  version "0.1.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/manybyte/pak/releases/download/v0.1.3/pak-0.1.3-macos-arm64.tar.xz"
      sha256 "bb856be3abf3148d8d4fc7824618b6a6a1b9831e4aa6d7eca6f9d9021dd7c293"
    end
    if Hardware::CPU.intel?
      url "https://github.com/manybyte/pak/releases/download/v0.1.3/pak-0.1.3-macos-x64.tar.xz"
      sha256 "afc019993b4ab29a1f29e8937de32b80360b192a655a35ea65751fdbc3abd37f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/manybyte/pak/releases/download/v0.1.3/pak-0.1.3-linux-arm64.tar.xz"
      sha256 "5e4382e5ff0a0eb18e8981d17bcbeb95f2bf8824352a1bd75e9b39f41e6a3805"
    end
    if Hardware::CPU.intel?
      url "https://github.com/manybyte/pak/releases/download/v0.1.3/pak-0.1.3-linux-x64.tar.xz"
      sha256 "e967f15bef696e1ab0b77c61141d4c3be0907cd900b4f47e1e3962ac6826fce7"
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
