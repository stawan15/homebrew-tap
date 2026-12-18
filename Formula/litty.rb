class Litty < Formula
  desc "Tiny, fast, zero-config terminal emulator"
  homepage "https://gitlab.com/sutipojr/litty"
  version "0.8.12"
  license "MIT"

  # macOS users: `brew install --cask stawan15/tap/litty` (the app bundle).
  depends_on :linux

  if Hardware::CPU.arm?
    url "https://gitlab.com/api/v4/projects/sutipojr%2Flitty/packages/generic/litty/#{version}/litty-#{version}-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "7e0d35c60aa2f01737b8c363823ab7ccf137d14660870f53b5838ce8e1be7f2d"
  else
    url "https://gitlab.com/api/v4/projects/sutipojr%2Flitty/packages/generic/litty/#{version}/litty-#{version}-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "64fe4c6fe4d169e09324fead06546f567c51d752ceab56e457a6f7810242c432"
  end

  def install
    bin.install "litty"
    (share/"applications").install "litty.desktop"
    (share/"icons/hicolor/512x512/apps").install "litty.png"
  end

  test do
    assert_predicate bin/"litty", :executable?
  end
end
