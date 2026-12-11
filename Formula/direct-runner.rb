class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.191.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.191.1/direct-runner-3.191.1-osx-arm64.tar.gz"
      sha256 "742b99f7f139bb8cba7aeb3e8e46cc2a768062d547a82d488ff0789190a8c55d"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.191.1/direct-runner-3.191.1-osx-x64.tar.gz"
      sha256 "7a33091722572370d76417a2bb5318e4e77a87b8b8f9e7396be507aa79262daa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.191.1/direct-runner-3.191.1-linux-arm64.tar.gz"
      sha256 "a451e5e753634d90af7766131b8dd5f7e355b2d20b74083e42f57f752d68afd2"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.191.1/direct-runner-3.191.1-linux-x64.tar.gz"
      sha256 "728ac6a0feec0157ad3d56efdbe3f77d3d80e952ef8e51ea82e5f08a78a3c661"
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
