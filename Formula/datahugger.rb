class Datahugger < Formula
  desc "Tool for fetching data and metadata from DOI or URL."
  homepage "https://github.com/EOSC-Data-Commons/datahugger-ng"
  version "0.6.10"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/EOSC-Data-Commons/datahugger-ng/releases/download/v0.6.10/datahugger-aarch64-apple-darwin.tar.xz"
      sha256 "5e1677249c942b09c68f5dc78bf56cabffbd7a867acd0f7f00d6c1d3d244c15c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/EOSC-Data-Commons/datahugger-ng/releases/download/v0.6.10/datahugger-x86_64-apple-darwin.tar.xz"
      sha256 "b2fa729652f2af88473a2093f46ca67a7700c3a77a4c0e0451d270b17b3668f6"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/EOSC-Data-Commons/datahugger-ng/releases/download/v0.6.10/datahugger-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "901d068fee30bb9938d73ce480da895be09b6487fa85fe7e17440d0217e74a35"
    end
    if Hardware::CPU.intel?
      url "https://github.com/EOSC-Data-Commons/datahugger-ng/releases/download/v0.6.10/datahugger-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1a1a5940eb5dda858ff0f3222a7da89721a7812fa6c99411701c471071b72f2f"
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
