class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.164.5"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.164.5/direct-runner-3.164.5-osx-arm64.tar.gz"
      sha256 "cbfe06b9bef9842058c80f13e326107ab5e78d1bf13c89b4b8a662c45ecab097"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.164.5/direct-runner-3.164.5-osx-x64.tar.gz"
      sha256 "04c386d6f939e570b4de7d8205e7e987ebd551846109cc63be2a96b2c12711ad"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.164.5/direct-runner-3.164.5-linux-arm64.tar.gz"
      sha256 "6b0af623b6c4d68acb8bcfb6ab3d1e93e6ecd9fdc952af51a1d6c097906b3027"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.164.5/direct-runner-3.164.5-linux-x64.tar.gz"
      sha256 "6820660ca96f458a04e9841dd4e5e1160910f671a2cd63222fa048667c375b7c"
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
