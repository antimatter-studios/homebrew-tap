# typed: false
# frozen_string_literal: true

# Maintained by this tap, not by the project that ships asc. Only the version and
# the four checksums are rewritten by "Sync formulae from releases" — everything
# else here is edited by hand. Same shape as ddt: underscore-separated release assets.
class Asc < Formula
  desc "Declarative, reviewable App Store Connect configuration CLI"
  homepage "https://github.com/antimatter-studios/app-store-connect"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/antimatter-studios/app-store-connect/releases/download/v#{version}/asc_#{version}_darwin_arm64.tar.gz"
      sha256 "ee028a8d3316de283251c9b7f2c7a34c616b3a2576c0c9b028c8d2e01b64f4b5"
    end
    on_intel do
      url "https://github.com/antimatter-studios/app-store-connect/releases/download/v#{version}/asc_#{version}_darwin_amd64.tar.gz"
      sha256 "d52e9d24ba99af1d98108e83538da774ccbcdd4828273231072480115af79929"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/antimatter-studios/app-store-connect/releases/download/v#{version}/asc_#{version}_linux_arm64.tar.gz"
      sha256 "45dd60bfdb3ebe6c9a84ebab2966157594953d49128d2394012b4ee2cfee4f9b"
    end
    on_intel do
      url "https://github.com/antimatter-studios/app-store-connect/releases/download/v#{version}/asc_#{version}_linux_amd64.tar.gz"
      sha256 "73e4b876a379b877299ced040158e34ce2b016f30e0970915ed2db679492f76a"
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
