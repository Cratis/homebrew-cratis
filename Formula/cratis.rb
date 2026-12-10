class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.179.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.179.3/cratis-3.179.3-osx-arm64.tar.gz"
      sha256 "2ab56e131f9418cb39e42c5f7f3baaf8dffa9aaf7dc19f24aca68ab7e64426f0"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.179.3/cratis-3.179.3-osx-x64.tar.gz"
      sha256 "17696f2860753ebcdde46322068d5c3c91b30924bf52bd5a78c95f4c9649dcf0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.179.3/cratis-3.179.3-linux-arm64.tar.gz"
      sha256 "eb6dccb4ee88c28d9ca54a0b6a95ab6ca37da410798ad93d9775190908e4307a"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.179.3/cratis-3.179.3-linux-x64.tar.gz"
      sha256 "e463ed61b8d5f780076427243f8f0386a24e8d55b95ecc06c223d0fa818567af"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
