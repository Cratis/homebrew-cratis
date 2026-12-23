class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.258.6"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.258.6/direct-runner-3.258.6-osx-arm64.tar.gz"
      sha256 "d7cf866462b2bef7612e4ba04b23ef80f7eb3b937807f168f3becd4aa78baa00"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.258.6/direct-runner-3.258.6-osx-x64.tar.gz"
      sha256 "3759dfcc02e310492b50070cc7a3e5f07de32d62a51335094ef81d88697784e8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.258.6/direct-runner-3.258.6-linux-arm64.tar.gz"
      sha256 "4319f0265014b9dd4e2d927586883ef1ccf923a7e947799d7a11c7f4bbb94218"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.258.6/direct-runner-3.258.6-linux-x64.tar.gz"
      sha256 "9491b699dd380c2c2d8b557a9c9dafff8a0d23bc4f4c2a03570f5969dd5bc91e"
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
