class Dcert < Formula
  desc "Decode, validate and convert X.509 certificates and diagnose TLS endpoints"
  homepage "https://github.com/SCGIS-Wales/dcert"
  version "4.0.22"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/SCGIS-Wales/dcert/releases/download/v4.0.22/dcert-x86_64-apple-darwin.tar.gz"
      sha256 "c2f635f08a765b318b979247db8265a5ebd392d4dab6db6ee3396491ee829130"

      def install
        bin.install "dcert"
        bin.install "dcert-mcp"
      end
    end

    on_arm do
      url "https://github.com/SCGIS-Wales/dcert/releases/download/v4.0.22/dcert-aarch64-apple-darwin.tar.gz"
      sha256 "a4ebe36abde43b211fbf4c36d83bd4c12b081d3503adb20d6413480bf031df05"

      def install
        bin.install "dcert"
        bin.install "dcert-mcp"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/SCGIS-Wales/dcert/releases/download/v4.0.22/dcert-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7a794f108a0762191ae321e5acc432dee4de7da357eeb2247353a85a0e6f12c4"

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
