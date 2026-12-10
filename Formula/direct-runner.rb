class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.186.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.186.2/direct-runner-3.186.2-osx-arm64.tar.gz"
      sha256 "7d0c73fa54b0b2a0eb8037c0157eb919f3326fceab2986b97c34a9e67cf46cd7"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.186.2/direct-runner-3.186.2-osx-x64.tar.gz"
      sha256 "eec4121f3a37e6ce275954494d33fef5c399c878420b969e347ac6ebbc143904"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.186.2/direct-runner-3.186.2-linux-arm64.tar.gz"
      sha256 "5bf50ce6ff7cb6fa70cf1a7a238973a5a270322cf3087b0a17312a261d8962c0"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.186.2/direct-runner-3.186.2-linux-x64.tar.gz"
      sha256 "bda35a072a99155a392a87cba09e985c530e224454cdf44a4b699dfdd48d284b"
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
