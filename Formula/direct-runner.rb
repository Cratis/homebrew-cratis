class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.290.5"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.290.5/direct-runner-3.290.5-osx-arm64.tar.gz"
      sha256 "a6f9fc7d5e637e8507552b573e93a8c0a67f621c6276a7a7cefa9628739bcfcb"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.290.5/direct-runner-3.290.5-osx-x64.tar.gz"
      sha256 "90a3f59571fac7c6898cd66c6376eb60c357f376036f81d8b158479be978eec4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.290.5/direct-runner-3.290.5-linux-arm64.tar.gz"
      sha256 "fd5bff16df1e6c8e3780e0576ee641cb1c919ac4a17cfdce9c6ba11d2211783a"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.290.5/direct-runner-3.290.5-linux-x64.tar.gz"
      sha256 "89fabce048a9b150b4fa9552632f3fa768ef267ac6714cf8ef0f33a30325eeff"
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
