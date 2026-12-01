class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.165.16"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.16/cratis-3.165.16-osx-arm64.tar.gz"
      sha256 "1d35f07f3e8b1e1020cfb1cbc7b121382d0fe455d16e16eac34ee4c7b2b391ac"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.16/cratis-3.165.16-osx-x64.tar.gz"
      sha256 "9fff94c70f850be5c48a9acb6b48a6c4c38230a0eaa83c4ac5824cdc271c7f02"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.16/cratis-3.165.16-linux-arm64.tar.gz"
      sha256 "38696ceab70f34a855f646cc1f099d6d9f9e6807d4c55a6c4b7870a1539279b1"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.16/cratis-3.165.16-linux-x64.tar.gz"
      sha256 "a4d07235b8d7775e06859cf7023ad5570db840b6fe0d942d91055416ca470d38"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
