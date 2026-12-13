class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.211.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.211.0/direct-runner-3.211.0-osx-arm64.tar.gz"
      sha256 "d988da04dfea8b199a1dd90c163313a0209fcfe2efe01428f236742f7b4bfa5b"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.211.0/direct-runner-3.211.0-osx-x64.tar.gz"
      sha256 "950c2dfe1af343a8ee2d4e716cdcece4a8d8a2f733eba8782863feaa16f31fc2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.211.0/direct-runner-3.211.0-linux-arm64.tar.gz"
      sha256 "877ddfa00834b7a4dc15c302898381f1c8dcf3f7a989e119f145491cfb9aaed9"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.211.0/direct-runner-3.211.0-linux-x64.tar.gz"
      sha256 "8ad4aa0bb612985a1268aa25ce6c47871763208e5cd722d2fdfd24b117ac8d79"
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
