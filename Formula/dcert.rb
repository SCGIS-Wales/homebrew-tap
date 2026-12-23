class Dcert < Formula
  desc "Decode, validate and convert X.509 certificates and diagnose TLS endpoints"
  homepage "https://github.com/SCGIS-Wales/dcert"
  version "4.0.20"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/SCGIS-Wales/dcert/releases/download/v4.0.20/dcert-x86_64-apple-darwin.tar.gz"
      sha256 "ec1cf604b43b669f8cb7b7debdbf296255f364f6e002b92806fb302cf984b689"

      def install
        bin.install "dcert"
        bin.install "dcert-mcp"
      end
    end

    on_arm do
      url "https://github.com/SCGIS-Wales/dcert/releases/download/v4.0.20/dcert-aarch64-apple-darwin.tar.gz"
      sha256 "8fede28ed1920fa8a91f5d49e690dcf149a0894b10bfe17f11c095d4b03256a4"

      def install
        bin.install "dcert"
        bin.install "dcert-mcp"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/SCGIS-Wales/dcert/releases/download/v4.0.20/dcert-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "64b27890f129999be5732ee62f7624ea7a1d9c78c740e238bc0b823dfa0d825f"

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
