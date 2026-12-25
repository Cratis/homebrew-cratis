class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.266.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.266.2/direct-runner-3.266.2-osx-arm64.tar.gz"
      sha256 "c3228f412bd59f7eab29c638a063d0352ed3fc4b37f6f895dea2373905c2f53a"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.266.2/direct-runner-3.266.2-osx-x64.tar.gz"
      sha256 "0d03056fa390b4641d5217008bf8c8c98cddcab5c03d4a444f5596d854094382"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.266.2/direct-runner-3.266.2-linux-arm64.tar.gz"
      sha256 "f29f63acf3586d9347f7d1c465b1de424ac256283df38190e94fec009bd202ef"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.266.2/direct-runner-3.266.2-linux-x64.tar.gz"
      sha256 "478b855623f78b7d92dc2849311546df2670e0b570ce5f07b745a6379bacef9e"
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
