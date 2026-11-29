class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.155.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.155.3/direct-runner-3.155.3-osx-arm64.tar.gz"
      sha256 "83fe7e14eeed8edbee6e6f6b312b20ebb6874a7e1bdb37a689a29fbf999b2c28"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.155.3/direct-runner-3.155.3-osx-x64.tar.gz"
      sha256 "4a830df018168fe0c1dd69029672fd8d220fe1c2d72980739c84103b82c75de5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.155.3/direct-runner-3.155.3-linux-arm64.tar.gz"
      sha256 "9ac561073a37234159e24441199c500e1747e266494a4e2fd5ab1916bc783a5f"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.155.3/direct-runner-3.155.3-linux-x64.tar.gz"
      sha256 "13bd8761a65bb1836a3377e78b799d2e3a1bb8e1d15c3d9c066a0bcb2b95518a"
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
