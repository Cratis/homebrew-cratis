class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.276.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.276.1/direct-runner-3.276.1-osx-arm64.tar.gz"
      sha256 "f44206c14fa614652bf00224bd3eab961ff93c6275986bd502b91d284bd5625e"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.276.1/direct-runner-3.276.1-osx-x64.tar.gz"
      sha256 "a41e0246eba72363442476b9b504ec1db72c1f13549f96f1524ee24eff0d6506"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.276.1/direct-runner-3.276.1-linux-arm64.tar.gz"
      sha256 "0b0d9013b445786ef26d62d714a4a4d47e6ed2377e36464ec67678cb015c53c4"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.276.1/direct-runner-3.276.1-linux-x64.tar.gz"
      sha256 "9968e8ee50a934c72023c3bb314f0f1f2893125ee4d1d2f0cd4323f50bc25449"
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
