class Dcert < Formula
  desc "Decode, validate and convert X.509 certificates and diagnose TLS endpoints"
  homepage "https://github.com/SCGIS-Wales/dcert"
  version "4.0.18"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/SCGIS-Wales/dcert/releases/download/v4.0.18/dcert-x86_64-apple-darwin.tar.gz"
      sha256 "daaaa578cd74962e07e55c5fc556905ae2fd739572ad813e6620837ca986760e"

      def install
        bin.install "dcert"
        bin.install "dcert-mcp"
      end
    end

    on_arm do
      url "https://github.com/SCGIS-Wales/dcert/releases/download/v4.0.18/dcert-aarch64-apple-darwin.tar.gz"
      sha256 "6bf4539c69a24892f6afc63c57835b345f18bc38d7fa8e83a7a51caabc115a76"

      def install
        bin.install "dcert"
        bin.install "dcert-mcp"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/SCGIS-Wales/dcert/releases/download/v4.0.18/dcert-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f6305e40720b9e5aff1117477ce46b41c3f92ad3fdd0aa8b5aa7cacee43fc170"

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
