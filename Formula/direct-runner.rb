class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.280.7"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.280.7/direct-runner-3.280.7-osx-arm64.tar.gz"
      sha256 "e12c2ce10c2cd19418c8411dfc0df9a2e773ae0744af9a1cec9ec39721b46846"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.280.7/direct-runner-3.280.7-osx-x64.tar.gz"
      sha256 "904f6510d125e50b90b82d8476cf16c16e5c83308a7d3ad3bc3551c06ee015ea"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.280.7/direct-runner-3.280.7-linux-arm64.tar.gz"
      sha256 "2457744a99663a99fc3e896367fe936c013d5b790e11b20b77dd76841148d7bf"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.280.7/direct-runner-3.280.7-linux-x64.tar.gz"
      sha256 "d192179fa5862d0793b68c562aa4c6e25e4c81bf184377a44043dcc4ea14b94e"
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
