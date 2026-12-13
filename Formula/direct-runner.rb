class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.205.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.205.1/direct-runner-3.205.1-osx-arm64.tar.gz"
      sha256 "62358e297d60120ab56277038f9d493d9cca0e478f09763c9673cabdcc0e783c"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.205.1/direct-runner-3.205.1-osx-x64.tar.gz"
      sha256 "fa13941bb205114a3e8c77befad16ded7af2c946de9bac014127a06465ef3be1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.205.1/direct-runner-3.205.1-linux-arm64.tar.gz"
      sha256 "0cae9ac03f7a64c1d5c97911da1a39a5597e8270a1377cd48b637108d289f351"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.205.1/direct-runner-3.205.1-linux-x64.tar.gz"
      sha256 "014ab3ce087bf00137710231c937ba7eff451f842ee3777afb372e154419204d"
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
