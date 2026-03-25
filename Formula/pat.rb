class Pat < Formula
  desc "cat for Parquet files"
  homepage "https://github.com/ebommes/pat"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ebommes/pat/releases/download/v0.2.0/pat-aarch64-apple-darwin.tar.xz"
      sha256 "d4eea15310e0487179670d64677fc6b50aacaff881170a2c728062be49afcea1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ebommes/pat/releases/download/v0.2.0/pat-x86_64-apple-darwin.tar.xz"
      sha256 "9af55fb74e6c239c1447c641f133eecb903b24ffe6a7e12a01fc315ccf260a60"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ebommes/pat/releases/download/v0.2.0/pat-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e365c152f114910c0702ff49f1ffbd92e2c5dec298f4a1792216ed6525c6c972"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ebommes/pat/releases/download/v0.2.0/pat-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "adec7b89a371d14cf46f4c1eb41f42f05184295597af39c35d3f66432fb4809f"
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
