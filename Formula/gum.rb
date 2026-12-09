class Gum < Formula
  desc "Google Universal MCP CLI and stdio server"
  homepage "https://github.com/ehmo/gum"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ehmo/gum/releases/download/v2.4.0/gum_2.4.0_darwin_amd64.tar.gz"
      sha256 "648190bff3bb76b4048b891ea01c6e5cc53e9ba0407dfeeb305b90cdc77dca8e"
    end
    on_arm do
      url "https://github.com/ehmo/gum/releases/download/v2.4.0/gum_2.4.0_darwin_arm64.tar.gz"
      sha256 "d6fc939d512062f8628e54b3969a61f697a78dddb40c61bdc49621ea416b0b44"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ehmo/gum/releases/download/v2.4.0/gum_2.4.0_linux_amd64.tar.gz"
      sha256 "2eed4c29907702a9154b6365f425df0d38ec7a32593df2d1b2c040a948759e3e"
    end
    on_arm do
      url "https://github.com/ehmo/gum/releases/download/v2.4.0/gum_2.4.0_linux_arm64.tar.gz"
      sha256 "0895fc910ae3f7eb113e2b1e8ca53ce021f02222e86ae4745bc5147b441738c4"
    end
  end

  def install
    # Install the published binary byte for byte. brew fetches over curl, which
    # sets no com.apple.quarantine attribute, and the Go linker already ad-hoc
    # signs the darwin builds. Stripping quarantine or re-signing here would
    # only rewrite the file and break its match with release-binaries.sha256.
    libexec.install "gum"
    bin.write_exec_script libexec/"gum"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gum --version")
    assert_match "Run the gum MCP server", shell_output("#{bin}/gum mcp --help")
    system bin/"gum", "help"
  end
end
