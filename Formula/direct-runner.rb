class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.155.4"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.155.4/direct-runner-3.155.4-osx-arm64.tar.gz"
      sha256 "9e9fd1bab44b6d5cfa29ab4877b62e36649b969b5e553a727407affc2ab6f9ca"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.155.4/direct-runner-3.155.4-osx-x64.tar.gz"
      sha256 "3973d789a9d0735e4e735bb6d8223a9d47e809b0303620e9635bb5a7122c4857"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.155.4/direct-runner-3.155.4-linux-arm64.tar.gz"
      sha256 "d301c83274c22b707181182b451bfa8cba2ab0dbf22b12324a322e1e8aaa069e"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.155.4/direct-runner-3.155.4-linux-x64.tar.gz"
      sha256 "fe4c401a150c60e95be09665b0748e13fb22b7f959b010d868cd20fc68ee21e9"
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
