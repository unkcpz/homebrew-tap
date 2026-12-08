class Datahugger < Formula
  desc "Tool for fetching data and metadata from DOI or URL."
  homepage "https://github.com/EOSC-Data-Commons/datahugger-ng"
  version "0.6.11"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/EOSC-Data-Commons/datahugger-ng/releases/download/v0.6.11/datahugger-aarch64-apple-darwin.tar.xz"
      sha256 "aa9e15af5ca54244517d4a0d6b481645427bf14aa9a382ac5a6012513e3a293c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/EOSC-Data-Commons/datahugger-ng/releases/download/v0.6.11/datahugger-x86_64-apple-darwin.tar.xz"
      sha256 "70aea7dffce71465eb6fcc80ce8a28690c5eb75c13370f89d3caebd7a3485d0a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/EOSC-Data-Commons/datahugger-ng/releases/download/v0.6.11/datahugger-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9c38d267e5898b13ff07148b99702531112abfdd4ebca58f9b928aea13d1ddc3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/EOSC-Data-Commons/datahugger-ng/releases/download/v0.6.11/datahugger-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "87c619fe24a5fe481b3f6730a41aaf8ac77ae536dd79c9c0b408a69413a6c35e"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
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
      bin.install "datahugger"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "datahugger"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "datahugger"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "datahugger"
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
