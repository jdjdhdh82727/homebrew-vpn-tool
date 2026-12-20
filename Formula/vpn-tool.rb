class VpnTool < Formula
  desc "VPN Gateway Manager CLI"
  homepage "https://github.com/jdjdhdh82727/vpn-tool-node"
  version "1.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jdjdhdh82727/vpn-tool-node/releases/download/v1.0.0/vpn-tool-darwin-arm64-1.0.0.tar.gz"
      sha256 "7ce0526340ca2067aea6f68f6a39a3d8e1c5c0ee9d2bbd7ae8ce6265aaabef4d"
    else
      url "https://github.com/jdjdhdh82727/vpn-tool-node/releases/download/v1.0.0/vpn-tool-darwin-amd64-1.0.0.tar.gz"
      sha256 "0084de568e3f5154d1c9c5caf387d57bbac9ff73072f3499dbac18ce01ba490f"
    end
  end

  def install
    bin_candidates = [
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
