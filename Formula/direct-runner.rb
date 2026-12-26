class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.268.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.268.0/direct-runner-3.268.0-osx-arm64.tar.gz"
      sha256 "3dee1c3cf44ec5d7277de7a92e7908bfcbd8c8402e352084134d76e3fb0cce19"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.268.0/direct-runner-3.268.0-osx-x64.tar.gz"
      sha256 "dfe9b3d7eb01527fcd3406d53290b3b8a23b51476c49ac11ee0ce94b9142b59c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.268.0/direct-runner-3.268.0-linux-arm64.tar.gz"
      sha256 "8d4a423f0b34a61ea3255d6831dece44df71d491f9eb8c27f2e6f31b7d32ab3d"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.268.0/direct-runner-3.268.0-linux-x64.tar.gz"
      sha256 "e4a7acea9ce842cb23efe9dc1b93466190b9b8ac9186583ed3c0317806e73af7"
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
