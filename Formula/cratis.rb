class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.165.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.3/cratis-3.165.3-osx-arm64.tar.gz"
      sha256 "91a2b0e6934bbabd96e63f30bb40deaf0c595db981c69854ad693c4649de2224"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.3/cratis-3.165.3-osx-x64.tar.gz"
      sha256 "02fb09c2678480a512f7d997e89210893de62857f1d3683a1a7f06c97c066801"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.3/cratis-3.165.3-linux-arm64.tar.gz"
      sha256 "9f0dd935f21bbc9f77791ef8b2971c68e61294759cc80faaa562e467dfef0fda"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.3/cratis-3.165.3-linux-x64.tar.gz"
      sha256 "bb853de170c07d1e7c61110d52de44c1aa20f66c3d68043671c930d7e1e3e1cd"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
