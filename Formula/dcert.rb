class Dcert < Formula
  desc "Decode, validate and convert X.509 certificates and diagnose TLS endpoints"
  homepage "https://github.com/SCGIS-Wales/dcert"
  version "4.0.15"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/SCGIS-Wales/dcert/releases/download/v4.0.15/dcert-x86_64-apple-darwin.tar.gz"
      sha256 "c86d360fcf295b2deb7736a23ee6e1f69a6b2b25219ddfb6b2b9bfd9147cb0a7"

      def install
        bin.install "dcert"
        bin.install "dcert-mcp"
      end
    end

    on_arm do
      url "https://github.com/SCGIS-Wales/dcert/releases/download/v4.0.15/dcert-aarch64-apple-darwin.tar.gz"
      sha256 "0becfc39b2243619cdd7d6aeac49f36db2a5d82a67a5f9e0c99677b8d97226ae"

      def install
        bin.install "dcert"
        bin.install "dcert-mcp"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/SCGIS-Wales/dcert/releases/download/v4.0.15/dcert-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6efdc090859dca7fb5ab533c3761978d534940050f36506546d3602657fd7ccc"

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
