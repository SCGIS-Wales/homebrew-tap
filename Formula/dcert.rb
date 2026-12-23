class Dcert < Formula
  desc "Decode, validate and convert X.509 certificates and diagnose TLS endpoints"
  homepage "https://github.com/SCGIS-Wales/dcert"
  version "4.0.21"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/SCGIS-Wales/dcert/releases/download/v4.0.21/dcert-x86_64-apple-darwin.tar.gz"
      sha256 "ea73ec6f154018a0805defc5f65faa62491b031771145e7cd4f26a6b64005028"

      def install
        bin.install "dcert"
        bin.install "dcert-mcp"
      end
    end

    on_arm do
      url "https://github.com/SCGIS-Wales/dcert/releases/download/v4.0.21/dcert-aarch64-apple-darwin.tar.gz"
      sha256 "78c346401de2bbd41e7b7d4f4adeb9ef41b952a892aa77d77c619d886aa434c8"

      def install
        bin.install "dcert"
        bin.install "dcert-mcp"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/SCGIS-Wales/dcert/releases/download/v4.0.21/dcert-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e2050899725c6b5b234b53294bfb757d5dec6f9ec7981fbca4d0fd1c8785ef61"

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
