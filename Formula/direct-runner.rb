class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.191.4"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.191.4/direct-runner-3.191.4-osx-arm64.tar.gz"
      sha256 "a04c9ce8d1f1d1130deae5f1f9d6153d063fa311bd9f1a0ffd67d698e91b0733"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.191.4/direct-runner-3.191.4-osx-x64.tar.gz"
      sha256 "d137034ef9e2813b4042245f935b5940555894cba25c62dee06da1204af97ce6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.191.4/direct-runner-3.191.4-linux-arm64.tar.gz"
      sha256 "93c33fa980763d80b16e3913ae33e4bf5bd10017face9e693e174b56f0628931"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.191.4/direct-runner-3.191.4-linux-x64.tar.gz"
      sha256 "dac8600b1eaec53cf71d65acd25be642840ae19cac36cb35cddff2f95a1ef158"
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
