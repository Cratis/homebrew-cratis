class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.260.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.260.1/direct-runner-3.260.1-osx-arm64.tar.gz"
      sha256 "ea0082e772742ce29b479da105b23366f48f08c76455f47050d3426b59791920"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.260.1/direct-runner-3.260.1-osx-x64.tar.gz"
      sha256 "4747f60fbc1bbfbb78bb9c3b1450da1a73ba4259f79f8fc76325edcffb358c2a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.260.1/direct-runner-3.260.1-linux-arm64.tar.gz"
      sha256 "a9a83b4b62432c1f3e34939bfb6240607ba255db268ef7cbc39372c57a1c509e"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.260.1/direct-runner-3.260.1-linux-x64.tar.gz"
      sha256 "0a2dff4f0778022e5fe504bb0be912ffb7cdca5ea09c23b6f718fa195cd46f9d"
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
