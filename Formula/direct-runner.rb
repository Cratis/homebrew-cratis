class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.235.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.235.0/direct-runner-3.235.0-osx-arm64.tar.gz"
      sha256 "0aa3b325e9271341415fbe868353835bebc7028ce438971244cbe6f016dccbd6"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.235.0/direct-runner-3.235.0-osx-x64.tar.gz"
      sha256 "956ca82741a1fbd466e8fc7c5cd2a75d879d9480f68ef6df5b0965803c944172"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.235.0/direct-runner-3.235.0-linux-arm64.tar.gz"
      sha256 "120a15d6e9ade2b3128e26d6f11f8b9f32d95e26c9fe0a413a47c2458f00dc77"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.235.0/direct-runner-3.235.0-linux-x64.tar.gz"
      sha256 "c2b89a1563b98cc69843c0807195b318bb6cbf618f02d00c3bbc6afe202da319"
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
