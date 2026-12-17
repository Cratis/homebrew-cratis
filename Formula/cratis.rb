class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.180.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.180.0/cratis-3.180.0-osx-arm64.tar.gz"
      sha256 "7271220ffa116a7bec0856aefad59a7e9599b3136cba996b12d7fc7a8cb79364"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.180.0/cratis-3.180.0-osx-x64.tar.gz"
      sha256 "7fca9e8c8e8605a43defcad28c810402ffce57fb2e5d2e3105919d9e9f06f86d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.180.0/cratis-3.180.0-linux-arm64.tar.gz"
      sha256 "ef6fd12acbf588e25dc8b351cf62b0db75324e31abc46ae955f1340c4ccddc2e"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.180.0/cratis-3.180.0-linux-x64.tar.gz"
      sha256 "b4fe4ef27726783b0f4318024bba50688cbb1fd6ba3139aa9016825f113dcce7"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
