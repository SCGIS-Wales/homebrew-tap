class Dcert < Formula
  desc "Decode, validate and convert X.509 certificates and diagnose TLS endpoints"
  homepage "https://github.com/SCGIS-Wales/dcert"
  version "4.0.17"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/SCGIS-Wales/dcert/releases/download/v4.0.17/dcert-x86_64-apple-darwin.tar.gz"
      sha256 "a4a8e8d065c232aa9d6023fff5c735da4c5babf027aa5d1d8b607761a952da73"

      def install
        bin.install "dcert"
        bin.install "dcert-mcp"
      end
    end

    on_arm do
      url "https://github.com/SCGIS-Wales/dcert/releases/download/v4.0.17/dcert-aarch64-apple-darwin.tar.gz"
      sha256 "13fd99cc25967e5eb1d83d85bd0ea7902d1ce792b4901709211027906ab92807"

      def install
        bin.install "dcert"
        bin.install "dcert-mcp"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/SCGIS-Wales/dcert/releases/download/v4.0.17/dcert-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d423ad3624401e0eddd7c8b3a9a29445dd8c85f4898e1842d00a36e62d672766"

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
