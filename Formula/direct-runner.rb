class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.159.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.159.1/direct-runner-3.159.1-osx-arm64.tar.gz"
      sha256 "a31bda96dc1eeec565c50c46621549507f35095c8f278b05e3561a0060967864"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.159.1/direct-runner-3.159.1-osx-x64.tar.gz"
      sha256 "6941bb57c2d88102dfb779dc9fb716c1917adf75e6fb1edaa55b4e74e12cda02"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.159.1/direct-runner-3.159.1-linux-arm64.tar.gz"
      sha256 "04e99915d8b33c38d3b84cdd603b55e6f43b7208c3bad5011288dded341fc342"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.159.1/direct-runner-3.159.1-linux-x64.tar.gz"
      sha256 "435564c7a4ad65cc3432da3e9a5799ce5b57926bbb05bede3501e181c0eddb12"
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
