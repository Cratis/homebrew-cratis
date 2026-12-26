class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.268.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.268.1/direct-runner-3.268.1-osx-arm64.tar.gz"
      sha256 "930c280a6ad8c65c0ded29e92bc25ca48f9d5d10540c813ba1418cb18a29ee9c"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.268.1/direct-runner-3.268.1-osx-x64.tar.gz"
      sha256 "f783776b9da8dd16c9af10974273e903e461858af37c538cdbdd658ac981797d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.268.1/direct-runner-3.268.1-linux-arm64.tar.gz"
      sha256 "b114a4e3cc6514b23025ca862d6d518cfb65b7f6a78cc72beb2a4822ec249f89"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.268.1/direct-runner-3.268.1-linux-x64.tar.gz"
      sha256 "ad4290d66e29206920446b80d167eb5d6b76957c2c08e4c714e982ddba980b1d"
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
