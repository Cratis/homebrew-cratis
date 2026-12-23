class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.257.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.257.1/direct-runner-3.257.1-osx-arm64.tar.gz"
      sha256 "89e2a0ff947f5421c59cb7088bc71ace99643b525e3e8426d4ee1f1d5ae553d7"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.257.1/direct-runner-3.257.1-osx-x64.tar.gz"
      sha256 "ee02d77d0e7c6a585ebdd13dac0eb4550924d57ba4b3888aa8152bd0089dbad1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.257.1/direct-runner-3.257.1-linux-arm64.tar.gz"
      sha256 "98a718a8198c3e7714f40e6c97e66067f8e3418c167e4e774f423b3e84407970"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.257.1/direct-runner-3.257.1-linux-x64.tar.gz"
      sha256 "4c4c4baeb77460988b6a8e8c451b91220a3517165be248ad65933007d80b2cbd"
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
