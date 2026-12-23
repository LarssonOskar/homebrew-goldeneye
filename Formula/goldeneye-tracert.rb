class GoldeneyeTracert < Formula
  desc "Traceroute visualized as a GoldenEye satellite uplink terminal"
  homepage "https://github.com/LarssonOskar/goldeneye-tracert"
  url "https://github.com/LarssonOskar/goldeneye-tracert/releases/download/v0.8.0/goldeneye-tracert-0.8.0.tar.gz"
  sha256 "01ed8cc2ba04f24b80727e28324b1b1df82b386a549020c8457b03b28e97e01f"
  license "MIT"
  head "https://github.com/LarssonOskar/goldeneye-tracert.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/LarssonOskar/goldeneye-tracert/releases/download/v0.8.0/goldeneye-tracert-0.8.0-macos-arm64.tar.gz"
      sha256 "cb41399ec38d197e9f14a4defe992e6fea21e9b84ff2a7a1b8b6b6d7409eb13f"
    end

    on_intel do
      depends_on "node"
    end
  end

  on_linux do
    depends_on "node"
  end

  def install
    if OS.mac? && Hardware::CPU.arm? && !build.head?
      bin.install "goldeneye-tracert"
    else
      # package.json is required so Node treats the .ts files as ESM.
      libexec.install "src", "package.json"

      (bin/"goldeneye-tracert").write <<~SH
        #!/bin/sh
        exec "#{formula_opt_bin("node")}/node" "#{libexec}/src/cli.ts" "$@"
      SH
      chmod 0755, bin/"goldeneye-tracert"
    end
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
