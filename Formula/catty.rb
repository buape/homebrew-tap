class Catty < Formula
  desc "Personal assistant agent harness for Discord"
  homepage "https://github.com/buape/catty"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/buape/catty/releases/download/v0.7.0/catty-0.7.0-darwin-arm64.tar.gz"
      sha256 "0694ee1fa52089a8db02c854f60255082ec5c25f8a39cbc1239dba43c49152e0"
    end

    on_intel do
      url "https://github.com/buape/catty/releases/download/v0.7.0/catty-0.7.0-darwin-amd64.tar.gz"
      sha256 "5ea6792fd511104c1990a30e966856525035922455a4a7d6a8649f2c8c1a3f94"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/buape/catty/releases/download/v0.7.0/catty-0.7.0-linux-amd64.tar.gz"
      sha256 "f19b338c6fbce161c086e27dac7f4fdf366da99e222defc79b098ff42cd3771c"
    end

    on_arm do
      disable! date: "2026-12-28", because: "catty does not provide Linux ARM builds"
    end
  end

  def install
    bin.install "catty"
  end

  test do
    assert_path_exists bin/"catty"
  end
end
