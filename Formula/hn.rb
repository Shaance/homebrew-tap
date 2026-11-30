class Hn < Formula
  desc "Read Hacker News stories and comment threads in your terminal"
  homepage "https://github.com/Shaance/hn"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Shaance/hn/releases/download/tui-v0.4.0/hn-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "d497ea6d07886b6bd201b098e8fcee3ef1dc7cf4174cf0ad68dcf2d19aae16bc"
    end
    on_intel do
      url "https://github.com/Shaance/hn/releases/download/tui-v0.4.0/hn-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "62d819f92d76d08e9dd7692c33b76e6f55d80748b608d7ab037cc9795e229de5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Shaance/hn/releases/download/tui-v0.4.0/hn-0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fef79ff01af779983f4a86ddf292a63df0746bf34833e8f2f20e466892819fba"
    end
    on_intel do
      url "https://github.com/Shaance/hn/releases/download/tui-v0.4.0/hn-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0497481413f2cd36ffa713fcd1454fbf22ec5a381c720a90f0d818d4dcba6bae"
    end

    depends_on "openssl@3"
  end

  def install
    bin.install "hn"
  end

  test do
    assert_equal "hn #{version}\n", shell_output("#{bin}/hn --version")
  end
end
