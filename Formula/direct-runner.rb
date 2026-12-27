class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.276.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.276.0/direct-runner-3.276.0-osx-arm64.tar.gz"
      sha256 "dad458df30a2e68c1b65979721ec4c31483f6d04ad687e7fbf05b9615404466f"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.276.0/direct-runner-3.276.0-osx-x64.tar.gz"
      sha256 "afed7243a318c69e15975ac1ae60bb0254a7e814b067f6123f01d58df8d40111"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.276.0/direct-runner-3.276.0-linux-arm64.tar.gz"
      sha256 "38ab78eda496a5b1ed18d5b202d5a34dc50df4927c760e28d24a5a9f9f91d1b3"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.276.0/direct-runner-3.276.0-linux-x64.tar.gz"
      sha256 "6f1cc10dd7e024af6c432ea933b71598904bf4e267d0db0aba93c7516a6572bf"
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
