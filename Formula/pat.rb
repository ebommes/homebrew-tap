class Pat < Formula
  desc "cat for Parquet files"
  homepage "https://github.com/ebommes/pat"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ebommes/pat/releases/download/v0.1.0/pat-aarch64-apple-darwin.tar.xz"
      sha256 "d69870a5590643576f92d701c77b9b15fa0a6deac29a4078379a13d51250445e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ebommes/pat/releases/download/v0.1.0/pat-x86_64-apple-darwin.tar.xz"
      sha256 "a6b891678514d659854c3ff275ce9aacd971f6a25d9bfaa39ca0f820800a6a13"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ebommes/pat/releases/download/v0.1.0/pat-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8e8e34ee5598ebce84f8df888005319eeb6d17e14ae84409948c7ad39675b645"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ebommes/pat/releases/download/v0.1.0/pat-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "51cd19ea4b1dfe369f7397583b030ead5c5b51618f1a006027873a513d5489f4"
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
    bin.install "pat" if OS.mac? && Hardware::CPU.arm?
    bin.install "pat" if OS.mac? && Hardware::CPU.intel?
    bin.install "pat" if OS.linux? && Hardware::CPU.arm?
    bin.install "pat" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
