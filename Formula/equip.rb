# typed: false
# frozen_string_literal: true

class Equip < Formula
  desc "Agent skill manager — add, update, and install skills across coding agents"
  homepage "https://github.com/trentdavies/equip"
  version "0.1.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trentdavies/equip/releases/download/v#{version}/equip-aarch64-apple-darwin.tar.gz"
      sha256 "5d8b655058dfb6c93a2404fd76defb9c527c7f849e3907a23535e85617ef50b8"
    end
    on_intel do
      url "https://github.com/trentdavies/equip/releases/download/v#{version}/equip-x86_64-apple-darwin.tar.gz"
      sha256 "9bbcc035f20416f7822c0c8a63a3444cf69faee25e49f58aee4e8c1d6d936908"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trentdavies/equip/releases/download/v#{version}/equip-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f36a7e56484c2df324d4f1f8da7064b42c135f3df4a4fc118013069e3dce8141"
    end
    on_intel do
      url "https://github.com/trentdavies/equip/releases/download/v#{version}/equip-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "633262e43c03fe2cd303b7b7081d087e8425e7b47e975c7cf376c868c02dec51"
    end
  end

  def install
    bin.install "equip"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equip --version")
  end
end
