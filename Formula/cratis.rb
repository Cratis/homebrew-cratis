class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.165.5"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.5/cratis-3.165.5-osx-arm64.tar.gz"
      sha256 "9740488f14013222c4642d4d68017cc4b67cb697da9b97ff9e2a476cc41eb547"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.5/cratis-3.165.5-osx-x64.tar.gz"
      sha256 "69dd9df267852f5abb1c40eaf3cbc20c43c6ff44d22ca99865e02bed9287c565"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.5/cratis-3.165.5-linux-arm64.tar.gz"
      sha256 "4c55225f2955f67cc5f14819135768ef1c4cb2e6d6a449f8421e52c97f1fa689"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.5/cratis-3.165.5-linux-x64.tar.gz"
      sha256 "f446dfda1a1736e576b9cea4cdc1696b84216610dbcb34374d85b98d821aaad4"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
