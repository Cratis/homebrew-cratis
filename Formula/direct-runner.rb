class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.300.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.300.1/direct-runner-3.300.1-osx-arm64.tar.gz"
      sha256 "23b9b97f5559e1c8ac71f53b3b2950b8087e3c8d40a614d6ad68682f0c6aa10f"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.300.1/direct-runner-3.300.1-osx-x64.tar.gz"
      sha256 "14f4d1c7414c8284997e593f552acbdedd490f0dd353dfc7ce650dbe408ee7fc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.300.1/direct-runner-3.300.1-linux-arm64.tar.gz"
      sha256 "e7dca2850595f51ced4dc2334e0a3b75f928d74a79d5d77b076d67f6bb997422"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.300.1/direct-runner-3.300.1-linux-x64.tar.gz"
      sha256 "a69bc8b1c0aba6ba49b81fdd7c127518e09875fa52fd40e251a46c6216c3aa7b"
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
