class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.185.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.185.0/cratis-3.185.0-osx-arm64.tar.gz"
      sha256 "46996861974a0956613d5afd440b31ac706f733f4509136ae9870386f39621eb"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.185.0/cratis-3.185.0-osx-x64.tar.gz"
      sha256 "c0ed03140ef7b125491354b748fa7901149370f7a1ff2a267259ebf6b3e40516"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.185.0/cratis-3.185.0-linux-arm64.tar.gz"
      sha256 "da47ba369a3f26efb1081f7ebc1a90fd67737ccbe1aa82edcd67927c6ef728ce"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.185.0/cratis-3.185.0-linux-x64.tar.gz"
      sha256 "f1ba8712f50d7c157737ec9ebb05e9d40118ff88f9a609817b15adff823af0f0"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
