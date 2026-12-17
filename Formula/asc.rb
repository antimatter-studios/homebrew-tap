# typed: false
# frozen_string_literal: true

# Maintained by this tap, not by the project that ships asc. Only the version and
# the four checksums are rewritten by "Sync formulae from releases" — everything
# else here is edited by hand. Same shape as ddt: underscore-separated release assets.
class Asc < Formula
  desc "Declarative, reviewable App Store Connect configuration CLI"
  homepage "https://github.com/antimatter-studios/app-store-connect"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/antimatter-studios/app-store-connect/releases/download/v#{version}/asc_#{version}_darwin_arm64.tar.gz"
      sha256 "3e89936a9fe25a1b5836801194b6fb314f25aa8f405eafe9a1ce9d5a42ccc4e9"
    end
    on_intel do
      url "https://github.com/antimatter-studios/app-store-connect/releases/download/v#{version}/asc_#{version}_darwin_amd64.tar.gz"
      sha256 "959cd1b511448569424b01c1abd1ddfa60dcdcb4c2263fb34f0c080b9d334fbc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/antimatter-studios/app-store-connect/releases/download/v#{version}/asc_#{version}_linux_arm64.tar.gz"
      sha256 "4c45c66bbe6198aeea16d744032dd5b73ccaf924c14c635bc5ef7eb361806fe7"
    end
    on_intel do
      url "https://github.com/antimatter-studios/app-store-connect/releases/download/v#{version}/asc_#{version}_linux_amd64.tar.gz"
      sha256 "7ac7f1f8df45c74885cc8d84e0b9c48ee5e80b006f8fbcc382ed6bb6d1545e1c"
    end
  end

  def install
    bin.install Dir["*/asc"].first
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc version")
    assert_match "Usage:", shell_output("#{bin}/asc --help 2>&1")
  end
end
