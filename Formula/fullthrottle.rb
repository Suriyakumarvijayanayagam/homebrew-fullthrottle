class Fullthrottle < Formula
  desc "Get full capacity from small local LLMs: doctor, smart-thinking proxy, MCP server"
  homepage "https://github.com/Suriyakumarvijayanayagam/Fullthrottle"
  version "0.8.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Suriyakumarvijayanayagam/Fullthrottle/releases/download/v0.8.3/fullthrottle-v0.8.3-aarch64-apple-darwin.tar.gz"
      sha256 "c66dfc0932764b8a903fca073d10c79220f043202ea3fd4e80d3a9f8dbe3eea5"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Suriyakumarvijayanayagam/Fullthrottle/releases/download/v0.8.3/fullthrottle-v0.8.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "61e28c8db870e8bc613b8acf2c20b071d40b4d7a0ba0b9f55b07a45ec6215df1"
    end
  end

  def install
    bin.install "fullthrottle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fullthrottle --version")
  end
end
