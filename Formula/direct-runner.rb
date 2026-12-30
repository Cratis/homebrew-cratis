class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.294.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.294.1/direct-runner-3.294.1-osx-arm64.tar.gz"
      sha256 "45e5dfc193aac5653a525372fbc6d49216d431c43e9c43acfa7e59df80a7f744"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.294.1/direct-runner-3.294.1-osx-x64.tar.gz"
      sha256 "981a5fba97b65e547382873688be6adcdaa381ddc30c21ff143bede1dfe6debe"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.294.1/direct-runner-3.294.1-linux-arm64.tar.gz"
      sha256 "7b6fac3d7c0f480f61ffc8dbb7851b779430857760b4594b87926951503cc32f"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.294.1/direct-runner-3.294.1-linux-x64.tar.gz"
      sha256 "5ec014142f8ff299c1d5ae16f67c67d9a3cdd0d67a3aa64241d46e63cf1f4be7"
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
