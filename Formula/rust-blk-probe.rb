# typed: false
# frozen_string_literal: true

class RustBlkProbe < Formula
  desc "Probe disk image partition tables and identify filesystems"
  homepage "https://github.com/antimatter-studios/rust-disk-partitions"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/antimatter-studios/rust-disk-partitions/releases/download/blk-probe-v#{version}/rust-blk-probe-#{version}-darwin-arm64.tar.gz"
      sha256 "dc612b85521c7202af91baa2c8e0cb2020f3fa4b0261d1edc590976dec891c27"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/antimatter-studios/rust-disk-partitions/releases/download/blk-probe-v#{version}/rust-blk-probe-#{version}-linux-x86_64.tar.gz"
      sha256 "30becd038290418c12fb9486f0890fe9d16fec76552ceae33982b20ab6b75d8a"
    end
  end

  def install
    bin.install "bin/blk.probe"
  end

  test do
    assert_equal "blk.probe (rust-blk-probe) #{version}", shell_output("#{bin}/blk.probe --version").strip
  end
end
