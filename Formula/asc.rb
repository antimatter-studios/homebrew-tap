# typed: false
# frozen_string_literal: true

# Maintained by this tap, not by the project that ships asc. Only the version and
# the four checksums are rewritten by "Sync formulae from releases" — everything
# else here is edited by hand. Same shape as ddt: underscore-separated release assets.
class Asc < Formula
  desc "Declarative, reviewable App Store Connect configuration CLI"
  homepage "https://github.com/antimatter-studios/app-store-connect"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/antimatter-studios/app-store-connect/releases/download/v#{version}/asc_#{version}_darwin_arm64.tar.gz"
      sha256 "da4cf76013bb3635b628f4c4f392bf7097210b3ff335c1d2b1afc83364cd17ce"
    end
    on_intel do
      url "https://github.com/antimatter-studios/app-store-connect/releases/download/v#{version}/asc_#{version}_darwin_amd64.tar.gz"
      sha256 "17cba4ea67eceec7e06d65ca50b19b7c05d8d8cb6859ad473e0d909911a0ce22"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/antimatter-studios/app-store-connect/releases/download/v#{version}/asc_#{version}_linux_arm64.tar.gz"
      sha256 "22bae00237035ad0252b1a6c5364efe0f9e3fbfedaaf90ece08b7cae4780c77a"
    end
    on_intel do
      url "https://github.com/antimatter-studios/app-store-connect/releases/download/v#{version}/asc_#{version}_linux_amd64.tar.gz"
      sha256 "2fb2de92166614c377f59cd65b7a0d75468555c0c2f30946da4183bcec271755"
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
