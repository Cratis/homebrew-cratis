class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.264.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.264.2/direct-runner-3.264.2-osx-arm64.tar.gz"
      sha256 "1ee6ac28ac1fec3469bf877dd0f712675c08f6a060e0f4c3e722b80298a6bb17"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.264.2/direct-runner-3.264.2-osx-x64.tar.gz"
      sha256 "fb50cf92efdd177ecc9759edf3effd28b09c071dcf84dbc87008495ed20cbd42"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.264.2/direct-runner-3.264.2-linux-arm64.tar.gz"
      sha256 "25dda8a5f2b82d3134a18981d35fd6cf3e4adcd8e8523c87d9fdf63faba000c7"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.264.2/direct-runner-3.264.2-linux-x64.tar.gz"
      sha256 "23fe98f51ee59302ba63916c95082f10b24145d93baf5041f247abca01e97116"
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
