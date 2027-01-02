class GoldeneyeTracert < Formula
  desc "Traceroute visualized as a GoldenEye satellite uplink terminal"
  homepage "https://github.com/LarssonOskar/goldeneye-tracert"
  version "0.8.3"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/LarssonOskar/goldeneye-tracert/releases/download/v0.8.3/goldeneye-tracert-0.8.3-macos-arm64.tar.gz"
    sha256 "6ddf0971a94b961bd1ba1033e234b825ebea721cbc53e6d7446918b16f095bd4"
  end

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/LarssonOskar/goldeneye-tracert/releases/download/v0.8.3/goldeneye-tracert-0.8.3-macos-x64.tar.gz"
    sha256 "d97e8869625bdb201b2009b82b2029c150a8579e7ab5232aa9fabe5ab1b17c58"
  end

  if OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
    url "https://github.com/LarssonOskar/goldeneye-tracert/releases/download/v0.8.3/goldeneye-tracert-0.8.3-linux-x64.tar.gz"
    sha256 "3be574287ef625c02da8401ecf6aaf6fadbc48aace944d66f58b25627336dfca"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/LarssonOskar/goldeneye-tracert/releases/download/v0.8.3/goldeneye-tracert-0.8.3-linux-arm64.tar.gz"
    sha256 "3adb042557f92ec6c7df9c0fe510dcec0a86a77bae5385c3402d5b4f44086eab"
  end

  def install
    bin.install "goldeneye-tracert"
  end

  def caveats
    return unless OS.linux?

    <<~EOS
      goldeneye-tracert requires traceroute on Linux. Install it with your
      distribution's package manager, for example:
        sudo apt install traceroute
    EOS
  end

  test do
    assert_match "goldeneye-tracert #{version}",
                 shell_output("#{bin}/goldeneye-tracert --version")
    assert_match "GOLDENEYE",
                 shell_output("#{bin}/goldeneye-tracert --demo --once --no-color --width 80 --height 24")
  end
end
