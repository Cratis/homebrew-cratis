class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.226.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.226.0/direct-runner-3.226.0-osx-arm64.tar.gz"
      sha256 "1815f02ffd4f8b841075aa5e9d12860cd0dcf97d200cf0e9f679708a01fc51df"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.226.0/direct-runner-3.226.0-osx-x64.tar.gz"
      sha256 "3cafdf5d4c8afb71372d0697234f4ff3fefe7468b66d15d536bc03cf91729c08"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.226.0/direct-runner-3.226.0-linux-arm64.tar.gz"
      sha256 "31e357eaac5be8746163f3ae3361ee5e6badf6f257ae315c162bc9dc3e0a567e"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.226.0/direct-runner-3.226.0-linux-x64.tar.gz"
      sha256 "e111c301a069b68f4238936039192f19a697f61f81a34c68a236401aa3ebcd89"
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
