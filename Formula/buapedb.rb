class Buapedb < Formula
  desc "Database access for Buape"
  homepage "https://github.com/buape/buapedb"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/buape/buapedb/releases/download/v0.2.0/buapedb-0.2.0-darwin-arm64.tar.gz"
      sha256 "b421bd4c185b3c85d779a915132739acaf4cea86543b16073cf94fedcd3501ab"
    end

    on_intel do
      url "https://github.com/buape/buapedb/releases/download/v0.2.0/buapedb-0.2.0-darwin-amd64.tar.gz"
      sha256 "0920e8b34c2e0c0a026cbbe04f2b57703898867fc8763f275719b30955dddabe"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/buape/buapedb/releases/download/v0.2.0/buapedb-0.2.0-linux-amd64.tar.gz"
      sha256 "03362c13a78d7b2236f5f5b0611f6207f63d46c26b92879144d61415c47b6c9b"
    end

    on_arm do
      disable! date: "2026-12-29", because: "buapedb does not provide Linux ARM builds"
    end
  end

  def install
    bin.install "buapedb"
  end

  test do
    assert_path_exists bin/"buapedb"
  end
end
