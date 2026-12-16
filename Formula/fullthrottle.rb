class Fullthrottle < Formula
  desc "Get full capacity from small local LLMs: doctor, thinking proxy, MCP server"
  homepage "https://github.com/Suriyakumarvijayanayagam/Fullthrottle"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Suriyakumarvijayanayagam/Fullthrottle/releases/download/v0.8.5/fullthrottle-v0.8.5-aarch64-apple-darwin.tar.gz"
      sha256 "ad6ef623384b1b613280a064b593d3acb1e3ba469d5e015d86c7184d0ce9646e"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Suriyakumarvijayanayagam/Fullthrottle/releases/download/v0.8.5/fullthrottle-v0.8.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9428ee9a6f39c064fa5bb7e9d5086ef3de3bba860b0d832c2bf649613ebc7345"
    end
  end

  def install
    bin.install "fullthrottle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fullthrottle --version")
  end
end
