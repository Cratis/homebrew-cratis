class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.165.9"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.9/cratis-3.165.9-osx-arm64.tar.gz"
      sha256 "6cf23dac36ac6130177f54807ce7c16093f79271341851f86ac740899fff8efc"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.9/cratis-3.165.9-osx-x64.tar.gz"
      sha256 "a0bba86f1323692740596edc0a6a200d1e52030c92c7751a7d9147cdfb23adc3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.9/cratis-3.165.9-linux-arm64.tar.gz"
      sha256 "6f414b8350d6c3fd9f1c8bf651e85a3b22f0f77938e75d68df3730fea57e0a30"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.9/cratis-3.165.9-linux-x64.tar.gz"
      sha256 "c4132c68169288abe081e9bcb4de09bac4ab8d05eb7558b9bf3840ae33e3d76f"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
