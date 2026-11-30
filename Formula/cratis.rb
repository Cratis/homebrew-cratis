class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.165.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.2/cratis-3.165.2-osx-arm64.tar.gz"
      sha256 "d4011541134f7eee712b3bb5eb75f7939e2112baae1cdc6cee743643d475fafb"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.2/cratis-3.165.2-osx-x64.tar.gz"
      sha256 "359a07f8701f5ed8000a197c63376473f283e932a6dbf631d9eae200996f9ad8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.2/cratis-3.165.2-linux-arm64.tar.gz"
      sha256 "9a74c40471dfcfe7679136d43105cb014f6aaa03c62b776c24a43d66bd730c7e"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.2/cratis-3.165.2-linux-x64.tar.gz"
      sha256 "4d1ed3b74e0904ac5e4f67346d22ef833859e25e100e8c7caa04579e99b1ebdf"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
