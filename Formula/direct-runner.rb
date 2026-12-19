class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.242.5"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.5/direct-runner-3.242.5-osx-arm64.tar.gz"
      sha256 "a3289099e8eb1ba225910eb85c969fea307e50f09095e1e303616fd12a729e97"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.5/direct-runner-3.242.5-osx-x64.tar.gz"
      sha256 "8af2375122405b0c3c9261b53c062850f2d284ffb9e8c071f8471eaa4793366c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.5/direct-runner-3.242.5-linux-arm64.tar.gz"
      sha256 "4898d82b0d013ac9167c9df5f5b954724f4c1591297737348f16c7629a62fa22"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.5/direct-runner-3.242.5-linux-x64.tar.gz"
      sha256 "9efdaabfc9ad0754bff4f3b03b1df18da3af53027ed83c40261293e9c815aff1"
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
