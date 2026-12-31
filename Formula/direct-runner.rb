class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.296.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.296.0/direct-runner-3.296.0-osx-arm64.tar.gz"
      sha256 "0727ab68cdce8a518a36edb4a252265868bc0d6c5a610edb19a2f4aedce4f159"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.296.0/direct-runner-3.296.0-osx-x64.tar.gz"
      sha256 "b41f3aa2422874bd54c8f9708434c777d151ea0a4b323abf8d654fcdce2af649"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.296.0/direct-runner-3.296.0-linux-arm64.tar.gz"
      sha256 "58e3ff48a9d0ce3af46f722b8f95f525f145b4b6c0b711105b2719928568a023"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.296.0/direct-runner-3.296.0-linux-x64.tar.gz"
      sha256 "37cd48b2567e9330c000e6a7f04d36e056e2f676d2768f8bc48cd2758379f67a"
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
