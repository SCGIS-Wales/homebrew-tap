class Dcert < Formula
  desc "Decode, validate and convert X.509 certificates and diagnose TLS endpoints"
  homepage "https://github.com/SCGIS-Wales/dcert"
  version "4.0.16"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/SCGIS-Wales/dcert/releases/download/v4.0.16/dcert-x86_64-apple-darwin.tar.gz"
      sha256 "44628c28d016406e960a3fddd4dc03d338a78837664285b4eec3c5fc2e7ae012"

      def install
        bin.install "dcert"
        bin.install "dcert-mcp"
      end
    end

    on_arm do
      url "https://github.com/SCGIS-Wales/dcert/releases/download/v4.0.16/dcert-aarch64-apple-darwin.tar.gz"
      sha256 "f1edb58f79bbe7765424f9b6e9ebd6a510f26b004e6ec268e2dd9b8b53dfe058"

      def install
        bin.install "dcert"
        bin.install "dcert-mcp"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/SCGIS-Wales/dcert/releases/download/v4.0.16/dcert-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e5cd25e460cdf5be3022061fc3ddb50b2c344346ef55a85369e9775185639c31"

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
