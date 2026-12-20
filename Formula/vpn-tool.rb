class VpnTool < Formula
  desc "VPN Gateway Manager CLI"
  homepage "https://github.com/jdjdhdh82727/vpn-tool-node"
  version "1.0.0"
  license "MIT"

  url "https://github.com/jdjdhdh82727/vpn-tool-node/releases/download/v1.0.0/vpn-tool-linux-amd64-1.0.0.tar.gz"
  sha256 "d75df200f40bce59b28b23a8e3947a4f0602901c97756577c4abdd262d01d305"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jdjdhdh82727/vpn-tool-node/releases/download/v1.0.0/vpn-tool-darwin-arm64-1.0.0.tar.gz"
      sha256 "7ce0526340ca2067aea6f68f6a39a3d8e1c5c0ee9d2bbd7ae8ce6265aaabef4d"
    else
      url "https://github.com/jdjdhdh82727/vpn-tool-node/releases/download/v1.0.0/vpn-tool-darwin-amd64-1.0.0.tar.gz"
      sha256 "0084de568e3f5154d1c9c5caf387d57bbac9ff73072f3499dbac18ce01ba490f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jdjdhdh82727/vpn-tool-node/releases/download/v1.0.0/vpn-tool-linux-arm64-1.0.0.tar.gz"
      sha256 "447c95a40bd6fc4b26c42db5e8b67304a21dfefba57cba444415891c19050171"
    else
      url "https://github.com/jdjdhdh82727/vpn-tool-node/releases/download/v1.0.0/vpn-tool-linux-amd64-1.0.0.tar.gz"
      sha256 "d75df200f40bce59b28b23a8e3947a4f0602901c97756577c4abdd262d01d305"
    end
  end

  def install
    bin_candidates = [
      "vpn-tool-linux-arm64",
      "vpn-tool-linux-amd64",
      "vpn-tool-darwin-arm64",
      "vpn-tool-darwin-amd64",
      "vpn-tool"
    ]
    found = bin_candidates.find { |name| File.exist?(name) }
    found ||= Dir["*"].find { |f| File.file?(f) && File.executable?(f) }
    odie "Could not locate compiled vpn-tool binary in archive" unless found

    bin.install found => "vpn-tool"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vpn-tool --version")
  end
end
