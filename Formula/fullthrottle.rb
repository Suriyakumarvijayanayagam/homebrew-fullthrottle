class Fullthrottle < Formula
  desc "Get full capacity from small local LLMs: doctor, smart-thinking proxy, MCP server"
  homepage "https://github.com/Suriyakumarvijayanayagam/Fullthrottle"
  version "0.8.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Suriyakumarvijayanayagam/Fullthrottle/releases/download/v0.8.1/fullthrottle-v0.8.1-aarch64-apple-darwin.tar.gz"
      sha256 "948baaa3c212cb6c41ff1626f3a3491e53a5b2e65b3c7709b8c4fdae1650cce5"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Suriyakumarvijayanayagam/Fullthrottle/releases/download/v0.8.1/fullthrottle-v0.8.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "97c6bb19627034b221213b2c96ba6646178d3fefba912f1a5e8eb6ff49d0bf22"
    end
  end

  def install
    bin.install "fullthrottle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fullthrottle --version")
  end
end
