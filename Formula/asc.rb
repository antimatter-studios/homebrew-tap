# typed: false
# frozen_string_literal: true

# Maintained by this tap, not by the project that ships asc. Only the version and
# the four checksums are rewritten by "Sync formulae from releases" — everything
# else here is edited by hand. Same shape as ddt: underscore-separated release assets.
class Asc < Formula
  desc "Declarative, reviewable App Store Connect configuration CLI"
  homepage "https://github.com/antimatter-studios/app-store-connect"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/antimatter-studios/app-store-connect/releases/download/v#{version}/asc_#{version}_darwin_arm64.tar.gz"
      sha256 "5d458b39a8a153873b54259b49c0e156a1041c29350c467df8dd018c057d9333"
    end
    on_intel do
      url "https://github.com/antimatter-studios/app-store-connect/releases/download/v#{version}/asc_#{version}_darwin_amd64.tar.gz"
      sha256 "9bbc8f69d11b78024eacb69c43a91ffac2651ab896d916ae46ccc7571889e319"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/antimatter-studios/app-store-connect/releases/download/v#{version}/asc_#{version}_linux_arm64.tar.gz"
      sha256 "b9785a510f232cc8b6b3f8886f26344a9d3e79eb3d612f957a41ca0918642536"
    end
    on_intel do
      url "https://github.com/antimatter-studios/app-store-connect/releases/download/v#{version}/asc_#{version}_linux_amd64.tar.gz"
      sha256 "ca44f6befceaaac8762467f41b1b17b0c52e3bce00422e7e46013568d4e71a7e"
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
