class Litty < Formula
  desc "Tiny, fast, zero-config terminal emulator"
  homepage "https://gitlab.com/sutipojr/litty"
  version "0.8.10"
  license "MIT"

  # macOS users: `brew install --cask stawan15/tap/litty` (the app bundle).
  depends_on :linux

  if Hardware::CPU.arm?
    url "https://gitlab.com/api/v4/projects/sutipojr%2Flitty/packages/generic/litty/#{version}/litty-#{version}-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "ee7925d78656b4acad1486db5f76345123bac76f7f6d6080c13afe67a58fdb2e"
  else
    url "https://gitlab.com/api/v4/projects/sutipojr%2Flitty/packages/generic/litty/#{version}/litty-#{version}-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "cb6b5e89538cd7282c55729ef1a2399d461901a73e453b087cdf6bbaa943764f"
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
