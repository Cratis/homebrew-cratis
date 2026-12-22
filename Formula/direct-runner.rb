class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.254.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.254.1/direct-runner-3.254.1-osx-arm64.tar.gz"
      sha256 "eb8223953652ba862e51d36bbe8fb541ee1cda24315ed8feebf7d5d0ffae4a9e"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.254.1/direct-runner-3.254.1-osx-x64.tar.gz"
      sha256 "d3265950e532a3a843524a2365a8eebd068abd6636835f2859162d6cf5b93c4a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.254.1/direct-runner-3.254.1-linux-arm64.tar.gz"
      sha256 "7dbd459eefd1fa366a9503e2ea2c973220fd824f813163189613e1a1b81192f0"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.254.1/direct-runner-3.254.1-linux-x64.tar.gz"
      sha256 "256e29983c66a125686a8b31e7a76602cc77994e63fe100be5f3ec6d97fa84d6"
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
