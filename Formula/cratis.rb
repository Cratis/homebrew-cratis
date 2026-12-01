class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.165.12"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.12/cratis-3.165.12-osx-arm64.tar.gz"
      sha256 "7f2ca910837d18f8cf9edd510e419666a56401636449330fa24b06af82b5e346"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.12/cratis-3.165.12-osx-x64.tar.gz"
      sha256 "ab041b951cb93f75a569a06fb6e6ec2ae6008ee5b16f9f5858804d8895c4c63e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.12/cratis-3.165.12-linux-arm64.tar.gz"
      sha256 "07ee6becf710131afdeb330a74db39aa99b61d739c4dc14e6ae4578fda9b2652"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.12/cratis-3.165.12-linux-x64.tar.gz"
      sha256 "3b5ff8333da141355fc5889d55e3967ce012f19f9ad1e5b566d81c4514b23d77"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
