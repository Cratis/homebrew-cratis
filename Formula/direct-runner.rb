class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.254.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.254.3/direct-runner-3.254.3-osx-arm64.tar.gz"
      sha256 "03c4690a22f13d5a34c7c8b20125e373d345e71faa6371dff4f874fbf7501cde"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.254.3/direct-runner-3.254.3-osx-x64.tar.gz"
      sha256 "70193845ce672f4089af4c0400af906c72eacb87a15bc8022216a07546f3af49"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.254.3/direct-runner-3.254.3-linux-arm64.tar.gz"
      sha256 "40e77541bbabaa1ea3f616aa6127996f30af4c905dac794e867e0564ccaef76a"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.254.3/direct-runner-3.254.3-linux-x64.tar.gz"
      sha256 "13e6fd09a93db4fdc2a64ab6e794f1a3de0645f39e90557e678b2331019db096"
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
