class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.250.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.250.1/direct-runner-3.250.1-osx-arm64.tar.gz"
      sha256 "2853a77a8850d1393c6f2ff3e8503c085f464208c7231df848ffd01d122a08a2"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.250.1/direct-runner-3.250.1-osx-x64.tar.gz"
      sha256 "b8a64d53dac208fb594770b6d41edf9548089379c22b5ea299ddfcc13c23fc88"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.250.1/direct-runner-3.250.1-linux-arm64.tar.gz"
      sha256 "25986528767e5b9d8de89bca36c7431aae30bd01cbdb1e64ca7ed37eb4b772c7"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.250.1/direct-runner-3.250.1-linux-x64.tar.gz"
      sha256 "57a9493d0c150f471818f2844eae694f85db8912559ba8b95778ef76d631b579"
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
