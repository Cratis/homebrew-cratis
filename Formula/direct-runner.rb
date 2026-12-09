class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.185.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.185.1/direct-runner-3.185.1-osx-arm64.tar.gz"
      sha256 "02841bf9a5b3b30250e76b7dd5942007c35daee0149877a1df24d76299475aa6"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.185.1/direct-runner-3.185.1-osx-x64.tar.gz"
      sha256 "b02d967e7c5c6a3c3d75912349228eac1ad6f854488afbfe144814f7819c0713"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.185.1/direct-runner-3.185.1-linux-arm64.tar.gz"
      sha256 "c5a0bb1641a396f50441677de3aa6c822048e2cfc9db350eccf43375f631e3f4"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.185.1/direct-runner-3.185.1-linux-x64.tar.gz"
      sha256 "2b8c2600e3a6fe9dd2b8b486c8ebee070f2149420d5f8c0137d86c5dd81b7bdc"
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
