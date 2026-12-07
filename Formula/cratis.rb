class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.167.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.167.3/cratis-3.167.3-osx-arm64.tar.gz"
      sha256 "e4a81946af948891d89d5831462c1aa84787f878a620451015ede1c106e3bbd2"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.167.3/cratis-3.167.3-osx-x64.tar.gz"
      sha256 "b5c021dc05e558f820076fb373f16119cc1ee1ab72133bb316725d26c8a09a04"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.167.3/cratis-3.167.3-linux-arm64.tar.gz"
      sha256 "f309e428f3dc2542e45b93ba688c023d15fb1da2dc99988ddb14058116e1d599"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.167.3/cratis-3.167.3-linux-x64.tar.gz"
      sha256 "3493b44262247cf6caa3495eb803601d2f2fcc68fb64f15fadb3c54862ed563e"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
