class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.186.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.186.1/direct-runner-3.186.1-osx-arm64.tar.gz"
      sha256 "2cc9e1bce490d781c8823eb89ed81c0b7171d3b459942d118829d472e37f5c7f"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.186.1/direct-runner-3.186.1-osx-x64.tar.gz"
      sha256 "df6d7dae17bd8098db5057980ee5e82ffb749a1d94c113db2f531582bf1ce7aa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.186.1/direct-runner-3.186.1-linux-arm64.tar.gz"
      sha256 "d28a78620181b259e2ae0ae5b814b6e9d626f35da663523816f549a651914c88"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.186.1/direct-runner-3.186.1-linux-x64.tar.gz"
      sha256 "f28010709d7085caaeb3e2cc28e09eedbea68ececc96773b91d25488a5162805"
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
