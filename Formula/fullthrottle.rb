class Fullthrottle < Formula
  desc "Get full capacity from small local LLMs: doctor, thinking proxy, MCP server"
  homepage "https://github.com/Suriyakumarvijayanayagam/Fullthrottle"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Suriyakumarvijayanayagam/Fullthrottle/releases/download/v0.8.4/fullthrottle-v0.8.4-aarch64-apple-darwin.tar.gz"
      sha256 "dab8505ede5ec4b6d2f6a54d5a004baa51315387cb107d46acb383b7d248df70"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Suriyakumarvijayanayagam/Fullthrottle/releases/download/v0.8.4/fullthrottle-v0.8.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "233eba4e236000a9d9c551fd97e3e206bb9ff8b62b81863ed78440db4def967a"
    end
  end

  def install
    bin.install "fullthrottle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fullthrottle --version")
  end
end
