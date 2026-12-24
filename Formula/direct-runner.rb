class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.260.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.260.2/direct-runner-3.260.2-osx-arm64.tar.gz"
      sha256 "902d753ba119d09131de9455064db98a7bcf701a92e868978929cc523a67701f"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.260.2/direct-runner-3.260.2-osx-x64.tar.gz"
      sha256 "41c36b86a9501fff3155d50864447ac9628582dbb148f4cd7331ed36c7ea86ce"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.260.2/direct-runner-3.260.2-linux-arm64.tar.gz"
      sha256 "13bd995d2f4ac129241c39ffadd60d2f8e185581cdd4d3e182955f1e585803c2"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.260.2/direct-runner-3.260.2-linux-x64.tar.gz"
      sha256 "642e32c5b187c8ad42e5ecee4977880eb858f5d8dd3dd8eca11048ca5e754051"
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
