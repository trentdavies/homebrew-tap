# typed: false
# frozen_string_literal: true

class Equip < Formula
  desc "Agent skill manager — add, update, and install skills across coding agents"
  homepage "https://github.com/trentdavies/equip"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trentdavies/equip/releases/download/v#{version}/equip-aarch64-apple-darwin.tar.gz"
      sha256 "PLACEHOLDER"
    end
    on_intel do
      url "https://github.com/trentdavies/equip/releases/download/v#{version}/equip-x86_64-apple-darwin.tar.gz"
      sha256 "PLACEHOLDER"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trentdavies/equip/releases/download/v#{version}/equip-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "PLACEHOLDER"
    end
    on_intel do
      url "https://github.com/trentdavies/equip/releases/download/v#{version}/equip-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "PLACEHOLDER"
    end
  end

  def install
    bin.install "equip"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/equip --version")
  end
end
