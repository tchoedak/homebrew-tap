class Dizzi < Formula
  desc "The dizzi command, including its daemon (`dizzi daemon`)"
  homepage "https://github.com/tchoedak/dizzi"
  version "0.0.16"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/tchoedak/dizzi/releases/download/v0.0.16/dizzi-aarch64-apple-darwin.tar.gz"
      sha256 "2e022f8b3510fe9e00dd4ba298151ae1817fc4ff9fda4ee0bbc8ffc02d490750"
    end
    if Hardware::CPU.intel?
      url "https://github.com/tchoedak/dizzi/releases/download/v0.0.16/dizzi-x86_64-apple-darwin.tar.gz"
      sha256 "2e4bd80fe9129128e5fdb09686eaeea0e90382f2eb29de3e76d15c35798003e0"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/tchoedak/dizzi/releases/download/v0.0.16/dizzi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2bc85f5993d3a2368925f71be48970de9d6757a46830c882e0d4b4b19818a0ae"
    end
    if Hardware::CPU.intel?
      url "https://github.com/tchoedak/dizzi/releases/download/v0.0.16/dizzi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b41225bcf202ca2725528a6144a3fbd5f08beeb710a0dee55f907cc5301a080b"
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
