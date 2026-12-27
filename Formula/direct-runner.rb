class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.275.5"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.275.5/direct-runner-3.275.5-osx-arm64.tar.gz"
      sha256 "c651671e1ecb4954cb96bcbfa689e24d9213b39437b4a5e75196be979c5ddd90"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.275.5/direct-runner-3.275.5-osx-x64.tar.gz"
      sha256 "cd63c4244b21477515fdd3fe4e3cc71672c447762cfb9ef684bcd3192c1774b5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.275.5/direct-runner-3.275.5-linux-arm64.tar.gz"
      sha256 "d2e2dd83770cc01314a9c32ed2f4008f2e36d9b269416e9d5d1e8e04cf001598"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.275.5/direct-runner-3.275.5-linux-x64.tar.gz"
      sha256 "7bd71307cef7b6def46838a04d104a768605c317e31a700396e432cfc3d3dbc1"
    end
  end

  def install
    bin.install "direct-runner"
  end

  service do
    run [opt_bin/"direct-runner"]
    keep_alive true
    log_path var/"log/direct-runner.log"
    error_log_path var/"log/direct-runner.log"
  end
end
