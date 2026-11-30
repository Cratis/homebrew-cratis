class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.163.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.163.0/cratis-3.163.0-osx-arm64.tar.gz"
      sha256 "23af4b58cf44b49af285d876d752203aedac277c641018b3b170a741618ca500"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.163.0/cratis-3.163.0-osx-x64.tar.gz"
      sha256 "98fd5ad6731edc58c351bff3de11d9a037ee8770dfe812021785f379567cc349"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.163.0/cratis-3.163.0-linux-arm64.tar.gz"
      sha256 "ed31196c82dc0eff730439c3f32b98566a8ae2aba88c2f1a38d5df12efc72ce6"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.163.0/cratis-3.163.0-linux-x64.tar.gz"
      sha256 "5d728886fbd5e7ca07d77a40b3ac388b6789e0efe8a2e03346c53d5bae5a5c68"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
