class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.262.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.262.0/direct-runner-3.262.0-osx-arm64.tar.gz"
      sha256 "cdab47de2f214ae309e993693c78e66942ba2431c78277d24297ee3d82530c26"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.262.0/direct-runner-3.262.0-osx-x64.tar.gz"
      sha256 "3c66ea814bbd9f136f780880c7e4a0209cebf035916ef0f97109d67534e99c5d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.262.0/direct-runner-3.262.0-linux-arm64.tar.gz"
      sha256 "178cb0695546d44146368f08eb8679435dede62fa3784158e6d10b4fc6093b33"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.262.0/direct-runner-3.262.0-linux-x64.tar.gz"
      sha256 "9a7b476f15ac87b181bb3d9bcc0fa5b7d430fd15ac57fcc0cc5fe8a40f1d3c90"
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
