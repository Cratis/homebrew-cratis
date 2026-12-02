class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.164.4"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.164.4/direct-runner-3.164.4-osx-arm64.tar.gz"
      sha256 "636bece51edb0a9fea4c4e941aceb2562877ac73be5a8906732ea4c9975e7579"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.164.4/direct-runner-3.164.4-osx-x64.tar.gz"
      sha256 "e7604878620186452d5372b9a62cb8f6e18fb4d612f6f118eb445beb308f0c57"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.164.4/direct-runner-3.164.4-linux-arm64.tar.gz"
      sha256 "43e2f4d9f2b8ef022d381e89f02c17755b5aee3ff038a0983b9b811aa0a8f371"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.164.4/direct-runner-3.164.4-linux-x64.tar.gz"
      sha256 "b2b5c7f818eab49c58dd2915ac32ec3d2a646050bb4fc108c79ecac320a2eb6f"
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
