class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.179.4"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.179.4/cratis-3.179.4-osx-arm64.tar.gz"
      sha256 "96e4253715f37bbd62cdc7fd1a751b5a3582ee562621d692a274fdac918127c4"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.179.4/cratis-3.179.4-osx-x64.tar.gz"
      sha256 "67dea3c63aaeb42e8a9b6cbcf72bfe58791663cf2d9ffa216cf4a13b33211f9f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.179.4/cratis-3.179.4-linux-arm64.tar.gz"
      sha256 "9ad05c2466050fb890adfc614845624f95b7cbf23136461752248646956477d5"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.179.4/cratis-3.179.4-linux-x64.tar.gz"
      sha256 "16a77e42cec717b987b3a2b763a48b32274f0aab611b4c5498d48be0cece3956"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
