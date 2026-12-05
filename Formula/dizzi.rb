class Dizzi < Formula
  desc "The dizzi command, including its daemon (`dizzi daemon`)"
  homepage "https://github.com/tchoedak/dizzi"
  version "0.0.6"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/tchoedak/dizzi/releases/download/v0.0.6/dizzi-aarch64-apple-darwin.tar.gz"
      sha256 "798c152bbe4acdba745fe7ed5e9439d79e46fc0aa4b37ebd551453406c1fb0ac"
    end
    if Hardware::CPU.intel?
      url "https://github.com/tchoedak/dizzi/releases/download/v0.0.6/dizzi-x86_64-apple-darwin.tar.gz"
      sha256 "bbb5159cde282787f7eaca37d4db399385f6791f19298c8f82db9a2795c6b0b1"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/tchoedak/dizzi/releases/download/v0.0.6/dizzi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9b084bd787445b2714ea7716774687fafb64ae8ebb61ac3a285991906f8875ae"
    end
    if Hardware::CPU.intel?
      url "https://github.com/tchoedak/dizzi/releases/download/v0.0.6/dizzi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1bd029610fddf29d0b526c4d092f3ec7fa2a7bb33666a850fcdae0ce6404b02c"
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
