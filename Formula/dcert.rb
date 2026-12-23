class Dcert < Formula
  desc "Decode, validate and convert X.509 certificates and diagnose TLS endpoints"
  homepage "https://github.com/SCGIS-Wales/dcert"
  version "4.0.19"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/SCGIS-Wales/dcert/releases/download/v4.0.19/dcert-x86_64-apple-darwin.tar.gz"
      sha256 "6b9ab660bdaabcc54d7604bef533154002de5aacb838c41f062f6f84b1dd51fa"

      def install
        bin.install "dcert"
        bin.install "dcert-mcp"
      end
    end

    on_arm do
      url "https://github.com/SCGIS-Wales/dcert/releases/download/v4.0.19/dcert-aarch64-apple-darwin.tar.gz"
      sha256 "01534353c4dd56288637a110ca970ba7c9df5378c064792465d69a10ece6d4c2"

      def install
        bin.install "dcert"
        bin.install "dcert-mcp"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/SCGIS-Wales/dcert/releases/download/v4.0.19/dcert-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "32d3484b4a3daf1711292357cba461e1999ba9cde8d3703601df8bdf2b60694f"

      def install
        bin.install "dcert"
        bin.install "dcert-mcp"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dcert --version")
  end
end
