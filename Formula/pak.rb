class Pak < Formula
  desc "Package manager for retro C and assembly development"
  homepage "https://github.com/manybyte/pak"
  version "0.1.4"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/manybyte/pak/releases/download/v0.1.4/pak-0.1.4-macos-arm64.tar.xz"
      sha256 "41f251a505a0c697c64f9b191161b37ee06539206be856d978b55b2fc34950b8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/manybyte/pak/releases/download/v0.1.4/pak-0.1.4-macos-x64.tar.xz"
      sha256 "cfdb69cfd25b9819028824214d8a83b3b271c9bcc5502ed06c46d139a6891ba2"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/manybyte/pak/releases/download/v0.1.4/pak-0.1.4-linux-arm64.tar.xz"
      sha256 "4ae27905c80853e8d92d4e0c1282919c9b8df511e5afdc47b6c212579eccc2fd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/manybyte/pak/releases/download/v0.1.4/pak-0.1.4-linux-x64.tar.xz"
      sha256 "aaa0cab162faafa7647c98b49880e1def4d012bd042dad5f522ee195f7535af8"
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
