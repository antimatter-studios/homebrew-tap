# typed: false
# frozen_string_literal: true

# Maintained by this tap, not by the project that ships asc. Only the version and
# the four checksums are rewritten by "Sync formulae from releases" — everything
# else here is edited by hand. Same shape as ddt: underscore-separated release assets.
class Asc < Formula
  desc "Declarative, reviewable App Store Connect configuration CLI"
  homepage "https://github.com/antimatter-studios/app-store-connect"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/antimatter-studios/app-store-connect/releases/download/v#{version}/asc_#{version}_darwin_arm64.tar.gz"
      sha256 "5365cef1d3ddb49b22f8cdaa0e9ca9041a68d605ac3a684e2ee37a7040110e74"
    end
    on_intel do
      url "https://github.com/antimatter-studios/app-store-connect/releases/download/v#{version}/asc_#{version}_darwin_amd64.tar.gz"
      sha256 "e1d9a11d141adc0802f4a7d529c48975829577953376dc08a3bf8fad1c193f97"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/antimatter-studios/app-store-connect/releases/download/v#{version}/asc_#{version}_linux_arm64.tar.gz"
      sha256 "0c13503b701fbc58b709fc822dcf58a73074a92fc0d18ede64cd9e0b95aa67e8"
    end
    on_intel do
      url "https://github.com/antimatter-studios/app-store-connect/releases/download/v#{version}/asc_#{version}_linux_amd64.tar.gz"
      sha256 "04a0f06f4dd40e541fca6f0fe4f7ad265af6584d67e315068c0aa8876dc8deb3"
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
