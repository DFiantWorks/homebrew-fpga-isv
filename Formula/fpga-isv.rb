class FpgaIsv < Formula
  desc "Interactive Sim Viewer: config-driven graphical panel viewer for interactive-sim"
  homepage "https://github.com/DFiantWorks/interactive-sim-viewer"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/DFiantWorks/interactive-sim-viewer/releases/download/v0.2.0/fpga-isv-0.2.0-macos-arm64.tar.gz"
      sha256 "5864718ffde854462e45c41248353829ecd948bf009bd9d7660b462194937058"
    end
    on_intel do
      url "https://github.com/DFiantWorks/interactive-sim-viewer/releases/download/v0.2.0/fpga-isv-0.2.0-macos-x86_64.tar.gz"
      sha256 "f6fa14b495b79880386c6851498f86e45c55007283d4dfdd8285b215bef74e06"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DFiantWorks/interactive-sim-viewer/releases/download/v0.2.0/fpga-isv-0.2.0-linux-arm64.tar.gz"
      sha256 "fe3ea52463f41d3a9d32dfe1e88e5e2bd5d76642af5068fe862bc30dd8b70677"
    end
    on_intel do
      url "https://github.com/DFiantWorks/interactive-sim-viewer/releases/download/v0.2.0/fpga-isv-0.2.0-linux-x86_64.tar.gz"
      sha256 "782aa16a8d2271b9f766b1d23ad555056fb779eb40eaaa01c704c8a5a7b14afe"
    end
  end

  def install
    bin.install "fpga-isv"
  end

  test do
    assert_match "fpga-isv", shell_output("#{bin}/fpga-isv --version")
  end
end
