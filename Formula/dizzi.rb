class Dizzi < Formula
  desc "The dizzi command, including its daemon (`dizzi daemon`)"
  homepage "https://github.com/tchoedak/dizzi"
  version "0.0.17"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/tchoedak/dizzi/releases/download/v0.0.17/dizzi-aarch64-apple-darwin.tar.gz"
      sha256 "a6b0630ebfaa1d55259ab3d409a47609a764a316875ad48e0c556f8149346faa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/tchoedak/dizzi/releases/download/v0.0.17/dizzi-x86_64-apple-darwin.tar.gz"
      sha256 "cc29c8ea099cddde985ae10bb61d462291a1a69ca3a51a294b578f74e8c24fd0"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/tchoedak/dizzi/releases/download/v0.0.17/dizzi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fb1a7b2925d7473213e7b72cab867d3f0eb55b1767410c9549d034a873427cf3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/tchoedak/dizzi/releases/download/v0.0.17/dizzi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "130418574e789907e5777890725f4fd074c4e83aa44daa272ea7af2fd8cf0dc0"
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
