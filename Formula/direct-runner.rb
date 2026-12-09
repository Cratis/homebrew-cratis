class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.185.7"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.185.7/direct-runner-3.185.7-osx-arm64.tar.gz"
      sha256 "1d792b3b2b9d832fa1b7e0fe6df03d2f667a80c2a59a96aff56ca474134df11d"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.185.7/direct-runner-3.185.7-osx-x64.tar.gz"
      sha256 "6ff51da024e35bf56b5eb75ea00345ceddbe9e9edd23b5563175bd0e9a47dfa9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.185.7/direct-runner-3.185.7-linux-arm64.tar.gz"
      sha256 "7a18c976ff7f468e8aab884e85a9dd7d6ce910a4305deffbc5c174911f0c814e"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.185.7/direct-runner-3.185.7-linux-x64.tar.gz"
      sha256 "ac2d3168495a5340402850a72fa28c4e1c57ebd70d055a7c10e0ba7dc139c174"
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
