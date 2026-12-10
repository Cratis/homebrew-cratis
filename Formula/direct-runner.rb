class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.187.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.187.1/direct-runner-3.187.1-osx-arm64.tar.gz"
      sha256 "fe8fba9a98a2f9b31ebebe216b449055b64e0363e6cac42dce9d79dae03a886e"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.187.1/direct-runner-3.187.1-osx-x64.tar.gz"
      sha256 "b399700730784c034a4470227e67c0bee50bae0d8ec03452a95aef594b4d42ff"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.187.1/direct-runner-3.187.1-linux-arm64.tar.gz"
      sha256 "b322eaeda93b7beb59e281cd8dbc67f94bf919f71d8cb602e03aadb3a7b4ec5f"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.187.1/direct-runner-3.187.1-linux-x64.tar.gz"
      sha256 "b27a3e7f5657376ad719f5cdef8785ecda3b5945b5370660458507d8cb99878e"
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
