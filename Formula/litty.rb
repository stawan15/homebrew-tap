class Litty < Formula
  desc "Tiny, fast, zero-config terminal emulator"
  homepage "https://gitlab.com/sutipojr/litty"
  version "0.8.18"
  license "MIT"

  # macOS users: `brew install --cask stawan15/tap/litty` (the app bundle).
  depends_on :linux

  if Hardware::CPU.arm?
    url "https://gitlab.com/api/v4/projects/sutipojr%2Flitty/packages/generic/litty/#{version}/litty-#{version}-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "520a41148df8dc275cecc2f780f80855ce0ebc6db676d082608da7cf0c47b233"
  else
    url "https://gitlab.com/api/v4/projects/sutipojr%2Flitty/packages/generic/litty/#{version}/litty-#{version}-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "ecdb7c90695c3dda3a0e7528a359f761fd217f0ccd6290998f397971a4904d27"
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
