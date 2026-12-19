class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.242.8"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.8/direct-runner-3.242.8-osx-arm64.tar.gz"
      sha256 "7e1d461086b462c52b36b81bfb325a264a120cf5468401fb6226d3175d758295"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.8/direct-runner-3.242.8-osx-x64.tar.gz"
      sha256 "6b950bb3b335e6edfc7d75cdc4c6b21dca1243868cecffcddd98ff91a78c957d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.8/direct-runner-3.242.8-linux-arm64.tar.gz"
      sha256 "bcbf2274bb34fabb09b06f77b972bb3d7aeef2452eb1ab5912464f46052bc322"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.8/direct-runner-3.242.8-linux-x64.tar.gz"
      sha256 "9eef1463dd137547ac4de9864b2d72660bec5f2541ad8a01ddd594c123bd9ec1"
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
