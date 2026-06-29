class FpgaIsv < Formula
  desc "Interactive Sim Viewer: config-driven graphical panel viewer for interactive-sim"
  homepage "https://github.com/DFiantWorks/interactive-sim-viewer"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/DFiantWorks/interactive-sim-viewer/releases/download/v0.1.0/fpga-isv-0.1.0-macos-arm64.tar.gz"
      sha256 "8136f9449ec5b77cc5cbdc1928750f00e934302da221df621b00ba108d2eab17"
    end
    on_intel do
      url "https://github.com/DFiantWorks/interactive-sim-viewer/releases/download/v0.1.0/fpga-isv-0.1.0-macos-x86_64.tar.gz"
      sha256 "cf73250988ef23b5a130c7c5e5b082a41472cec5b7682396e556c27a01e5dc00"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DFiantWorks/interactive-sim-viewer/releases/download/v0.1.0/fpga-isv-0.1.0-linux-arm64.tar.gz"
      sha256 "1fe25b7b9df2ae9771f11f35617253709e5597f810989233baf72fd89265a774"
    end
    on_intel do
      url "https://github.com/DFiantWorks/interactive-sim-viewer/releases/download/v0.1.0/fpga-isv-0.1.0-linux-x86_64.tar.gz"
      sha256 "a7a421095890fedd7d4aa8f887dd31508bc09bc013cf2445695402018080ec97"
    end
  end

  def install
    bin.install "fpga-isv"
  end

  test do
    assert_match "fpga-isv", shell_output("#{bin}/fpga-isv --version")
  end
end
