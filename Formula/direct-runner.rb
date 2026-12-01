class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.163.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.163.0/direct-runner-3.163.0-osx-arm64.tar.gz"
      sha256 "e24a1c3ec0019c73e036a56dd81183d10f886248ca48f221ea515f38704121e1"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.163.0/direct-runner-3.163.0-osx-x64.tar.gz"
      sha256 "4808b16134c3c3c277bf96c3196460e3d9bf2726ba44465536e541fc851fa8e8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.163.0/direct-runner-3.163.0-linux-arm64.tar.gz"
      sha256 "2aef0d7f50de168a2a9bbb87351e34997557c82cdadd15c61068da6b29ff71bb"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.163.0/direct-runner-3.163.0-linux-x64.tar.gz"
      sha256 "01b29eee78650c0e3ef98c979f773244b3c0073b68198ed5283057dcd70a3414"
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
