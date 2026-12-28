class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.281.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.281.1/direct-runner-3.281.1-osx-arm64.tar.gz"
      sha256 "51dbf37346d67f9a1ebf18d16c58e4ce3742b4725e0b3eabe678986ddc49db2e"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.281.1/direct-runner-3.281.1-osx-x64.tar.gz"
      sha256 "6073edafc9bd8d99847c168f08521874752b477abcdf8f1c1929c2287eefc647"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.281.1/direct-runner-3.281.1-linux-arm64.tar.gz"
      sha256 "07c404d14a6c85b3fd6c300bec03045f7bf76eeb224a889a8b69f96077fd63ca"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.281.1/direct-runner-3.281.1-linux-x64.tar.gz"
      sha256 "8e14fc51d38238d256e063d8f50ffa74f7925a6ee5f696671262b503a2fe0f2e"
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
