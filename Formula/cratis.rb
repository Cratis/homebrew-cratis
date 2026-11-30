class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.165.7"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.7/cratis-3.165.7-osx-arm64.tar.gz"
      sha256 "30840771edc946364f692706e2b96a8fd1b84d0dd16cb481da0c146c713615bd"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.7/cratis-3.165.7-osx-x64.tar.gz"
      sha256 "6444ee7ecc079a6978795abb51cd4855a628b7514e4f11dbca8de775675bc152"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.7/cratis-3.165.7-linux-arm64.tar.gz"
      sha256 "54378d145e1e327084231ccb8af064369b3e8882cdbf893df2901742bed2a3b0"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.7/cratis-3.165.7-linux-x64.tar.gz"
      sha256 "85a8db8a7fcdab9d03bd4ea0dc19f0d9691dafeed544fc3f594a0ae8cb11a265"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
