class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.165.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.1/cratis-3.165.1-osx-arm64.tar.gz"
      sha256 "a1cb1b4b8b461f659ebb1023dbfc247c42f0a38f35002972eccacf799fb267e7"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.1/cratis-3.165.1-osx-x64.tar.gz"
      sha256 "82f654a722bb1bc8383f3146f11e9bd52bc14c67328b0f15df0d5fae934ac51a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.1/cratis-3.165.1-linux-arm64.tar.gz"
      sha256 "b45b834ef9312edb216f9d59841d55f5963d8e8fea582b26f79e264c0427b556"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.1/cratis-3.165.1-linux-x64.tar.gz"
      sha256 "79986860eecb8d1fa1b24ea4b9d44df7857934d1ac79eb556b7e712192021669"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
