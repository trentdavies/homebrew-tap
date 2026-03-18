# typed: false
# frozen_string_literal: true

class Equip < Formula
  desc "Agent skill manager — add, update, and install skills across coding agents"
  homepage "https://github.com/trentdavies/equip"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trentdavies/equip/releases/download/v#{version}/equip-aarch64-apple-darwin.tar.gz"
      sha256 "18a22ee9b41ecfb262e297bc4bfee730598b7ef75f29e18132aa9c9379c9fb71"
    end
    on_intel do
      url "https://github.com/trentdavies/equip/releases/download/v#{version}/equip-x86_64-apple-darwin.tar.gz"
      sha256 "8b02bea76a2a757ba836488c7292ca34410e24b4346bde302f89c1e01fa310a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trentdavies/equip/releases/download/v#{version}/equip-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c989017f33e1a9288c2e8d31cdeaf7dd1442a9419ee02e16a6bad59ccb2c8870"
    end
    on_intel do
      url "https://github.com/trentdavies/equip/releases/download/v#{version}/equip-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "645f941e11732642bfd023b73d6e1b9518d3bad399e6162d648a5c0f28f2948b"
    end
  end

  def install
    bin.install "equip"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equip --version")
  end
end
