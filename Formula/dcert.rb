class Dcert < Formula
  desc "Decode, validate and convert X.509 certificates and diagnose TLS endpoints"
  homepage "https://github.com/SCGIS-Wales/dcert"
  version "4.0.23"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/SCGIS-Wales/dcert/releases/download/v4.0.23/dcert-x86_64-apple-darwin.tar.gz"
      sha256 "24ef4755d1c80a8807f8c0e7e06405bdd2c7cd1447af030beaa4055a5884b61a"

      def install
        bin.install "dcert"
        bin.install "dcert-mcp"
      end
    end

    on_arm do
      url "https://github.com/SCGIS-Wales/dcert/releases/download/v4.0.23/dcert-aarch64-apple-darwin.tar.gz"
      sha256 "6722e1985e2fdc3d56669a9710d1e1c3f52e0f176cf1ace342e1b0c60a5fd007"

      def install
        bin.install "dcert"
        bin.install "dcert-mcp"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/SCGIS-Wales/dcert/releases/download/v4.0.23/dcert-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3710a32ea4ac9140ee815e6a2dd98c3b2e7b185b46b8512c8099a0e118e53ddf"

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
