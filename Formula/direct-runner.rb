class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.292.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.292.2/direct-runner-3.292.2-osx-arm64.tar.gz"
      sha256 "b92223b6e007d83a210707a123a33eb355af4a5db30745ad34ff581d494c6fa1"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.292.2/direct-runner-3.292.2-osx-x64.tar.gz"
      sha256 "db952d416fef5f6602cdca14ad307b144b49c5bb0af7f38dd29a9c88d5a1aaec"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.292.2/direct-runner-3.292.2-linux-arm64.tar.gz"
      sha256 "f1d12c470bf9d1dbe01de1ab7995e066af782dd67027790a2234d6301bcc975f"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.292.2/direct-runner-3.292.2-linux-x64.tar.gz"
      sha256 "1fd5347a2fef537a99f0d79da9111fe420098d0eb561ba39e8456f39c1d68e42"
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
