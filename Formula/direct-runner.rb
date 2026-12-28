class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.280.6"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.280.6/direct-runner-3.280.6-osx-arm64.tar.gz"
      sha256 "6daa3a30ed443119ea62c55fff64276ba4d397eba1f2156ab8206d79cae2ffee"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.280.6/direct-runner-3.280.6-osx-x64.tar.gz"
      sha256 "58238553af3df3f60db622a6b9bf49d68c05418e75eee142d02f3643b5f8a39e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.280.6/direct-runner-3.280.6-linux-arm64.tar.gz"
      sha256 "05522c24051bd886a643d3c5e3616b07f5c8cb6bbe601603b500eddad3fac254"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.280.6/direct-runner-3.280.6-linux-x64.tar.gz"
      sha256 "7a2baba29dafb209bc5a5008dcf0ba2d797aaa51fa9c2ffd3b61b8925fed1f18"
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
