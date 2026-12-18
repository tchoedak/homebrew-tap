class Dizzi < Formula
  desc "The dizzi command, including its daemon (`dizzi daemon`)"
  homepage "https://github.com/tchoedak/dizzi"
  version "0.0.14"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/tchoedak/dizzi/releases/download/v0.0.14/dizzi-aarch64-apple-darwin.tar.gz"
      sha256 "0e6f6031cbc1b7301badae0d46366eb251433969c37968c7de6414f98c596c03"
    end
    if Hardware::CPU.intel?
      url "https://github.com/tchoedak/dizzi/releases/download/v0.0.14/dizzi-x86_64-apple-darwin.tar.gz"
      sha256 "c0378c87fd4fdca7d571f0ddc0c9466583750de29ff20ff8f6603d7ab082be87"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/tchoedak/dizzi/releases/download/v0.0.14/dizzi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "57e0ea9864d3c9c66dc41f917d9da71a99db1176c0d104b435d50c36c0aa48f2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/tchoedak/dizzi/releases/download/v0.0.14/dizzi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6a5fd212fe28427ab4c4625bd8161131dde7efbcb42492a29c284a7dcaa38829"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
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
      bin.install "dizzi"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "dizzi"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "dizzi"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "dizzi"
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
