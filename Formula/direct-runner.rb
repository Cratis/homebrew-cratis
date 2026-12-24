class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.260.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.260.0/direct-runner-3.260.0-osx-arm64.tar.gz"
      sha256 "9b1de42be073ae4bab1c9a13df003a860542ef9e0af12a9fa71743db742b6d3b"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.260.0/direct-runner-3.260.0-osx-x64.tar.gz"
      sha256 "c21c0434af43c9ae684210b3b6c3e27813ba0aadac6b0f2733d806efce2136d5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.260.0/direct-runner-3.260.0-linux-arm64.tar.gz"
      sha256 "21d89e6cbbe820532c78ae09016019453e775deb3cfda33f2858866852976f8f"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.260.0/direct-runner-3.260.0-linux-x64.tar.gz"
      sha256 "d6a8fde919f74fd30c775d3eba0a2d68dd646c789131d05fe787e42e1745f037"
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
