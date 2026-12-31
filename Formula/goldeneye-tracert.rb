class GoldeneyeTracert < Formula
  desc "Traceroute visualized as a GoldenEye satellite uplink terminal"
  homepage "https://github.com/LarssonOskar/goldeneye-tracert"
  version "0.8.2"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/LarssonOskar/goldeneye-tracert/releases/download/v0.8.2/goldeneye-tracert-0.8.2-macos-arm64.tar.gz"
    sha256 "f9cc398754bacc7a08cfff55747b73c647ea88b5bea8ed03b1e0cef275396787"
  end

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/LarssonOskar/goldeneye-tracert/releases/download/v0.8.2/goldeneye-tracert-0.8.2-macos-x64.tar.gz"
    sha256 "d61fc2113997fe76151d99d9e11444edb34ec2b186954f66dff32d0d86367808"
  end

  if OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
    url "https://github.com/LarssonOskar/goldeneye-tracert/releases/download/v0.8.2/goldeneye-tracert-0.8.2-linux-x64.tar.gz"
    sha256 "5f0d9267ebe8ad4cd91f84fc3d9d68d3ea8863d2077aefa3bea414056bd1d832"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/LarssonOskar/goldeneye-tracert/releases/download/v0.8.2/goldeneye-tracert-0.8.2-linux-arm64.tar.gz"
    sha256 "9f0010091999fd466c052bbe77bf2bb679eb9859ba0c83862130d5c0a15444ce"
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
