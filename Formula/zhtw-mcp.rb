class ZhtwMcp < Formula
  desc "MCP server for Traditional Chinese (zh-TW) text linting and normalization"
  homepage "https://github.com/dlackty/zhtw-mcp"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dlackty/zhtw-mcp/releases/download/v0.1.0/zhtw-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "6db706ab48a2195b4f12c9523dd5a38f992969580a9c55e36755dfd7dbe0f70f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dlackty/zhtw-mcp/releases/download/v0.1.0/zhtw-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "34197492b96bc8246a94704e9290b05094521811e373f763e5224d3d8c895297"
    end
  end
  if OS.linux? && Hardware::CPU.intel?
      url "https://github.com/dlackty/zhtw-mcp/releases/download/v0.1.0/zhtw-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9926c851f3d3782b19ac59c4b945f87d23b7acd9da13088f05db8cd71417ad00"
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":     {},
    "x86_64-apple-darwin":      {},
    "x86_64-unknown-linux-gnu": {},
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
    bin.install "zhtw-mcp" if OS.mac? && Hardware::CPU.arm?
    bin.install "zhtw-mcp" if OS.mac? && Hardware::CPU.intel?
    bin.install "zhtw-mcp" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
