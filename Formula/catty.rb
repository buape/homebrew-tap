class Catty < Formula
  desc "Personal assistant agent harness for Discord"
  homepage "https://github.com/buape/catty"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/buape/catty/releases/download/v0.6.4/catty-0.6.4-darwin-arm64.tar.gz"
      sha256 "2cfed148734b8858404cc881c16102807ea7d9f8179651b680726d525df5a81a"
    end

    on_intel do
      url "https://github.com/buape/catty/releases/download/v0.6.4/catty-0.6.4-darwin-amd64.tar.gz"
      sha256 "de6f09700f353f10715ea40d4aaf9f5fe9a62f45d92693ccddd6c40b846a2426"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/buape/catty/releases/download/v0.6.4/catty-0.6.4-linux-amd64.tar.gz"
      sha256 "b29936fdaacb4c974bec2725f2b6a37ac94ab9239dcf4ead7a581c72feca4520"
    end

    on_arm do
      disable! date: "2026-11-29", because: "catty does not provide Linux ARM builds"
    end
  end

  def install
    bin.install "catty"
  end

  test do
    assert_path_exists bin/"catty"
  end
end
