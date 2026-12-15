class Hn < Formula
  desc "Read Hacker News stories and comment threads in your terminal"
  homepage "https://github.com/Shaance/hn"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Shaance/hn/releases/download/tui-v0.5.0/hn-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "05a042f244860cfbf394726600fd9296961e196dcdd00474b0fd3c92a69baa5c"
    end
    on_intel do
      url "https://github.com/Shaance/hn/releases/download/tui-v0.5.0/hn-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "73ecb9c2e8c5de038ba7011ece06482716e9e5875e4fa870483a44a2b9e5b64a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Shaance/hn/releases/download/tui-v0.5.0/hn-0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "90fde7681f6f6a32a9e38a8f86c492fb40386e8d3ca711bb4bb1fd4184842cb1"
    end
    on_intel do
      url "https://github.com/Shaance/hn/releases/download/tui-v0.5.0/hn-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b13446c525e0cd6c8d691e5dc5066939707b556487863046b5d8d15420451cea"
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
