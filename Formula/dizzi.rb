class Dizzi < Formula
  desc "The dizzi command, including its daemon (`dizzi daemon`)"
  homepage "https://github.com/tchoedak/dizzi"
  version "0.0.11"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/tchoedak/dizzi/releases/download/v0.0.11/dizzi-aarch64-apple-darwin.tar.gz"
      sha256 "afcd89c8201605c852aa3eacdc7270f648b9f3e6f3003bbca06e9a25c71419da"
    end
    if Hardware::CPU.intel?
      url "https://github.com/tchoedak/dizzi/releases/download/v0.0.11/dizzi-x86_64-apple-darwin.tar.gz"
      sha256 "80a347a5dc535c88092e7a3dbcd7f544c339c54890b6c58d6ea471aeca9901d7"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/tchoedak/dizzi/releases/download/v0.0.11/dizzi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "06d8b2c5930760f1334044eac51ee06ce90c984ce9fd7f9e6f868029b0243a37"
    end
    if Hardware::CPU.intel?
      url "https://github.com/tchoedak/dizzi/releases/download/v0.0.11/dizzi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bbf25345d1083e9565345a814ef390c04eef7e43878f805354087882083dc0ef"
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
