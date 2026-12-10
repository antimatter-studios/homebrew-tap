# typed: false
# frozen_string_literal: true

# Maintained by this tap, not by the project that ships cpami. Only the version and
# the four checksums are rewritten by "Sync formulae from releases" — everything
# else here is edited by hand. Same shape as ddt: goreleaser asset names.
class Cpami < Formula
  desc "One list of agent accounts behind the CLIProxyAPI gateway, and which to use now"
  homepage "https://github.com/antimatter-studios/cpami"
  version "0.1.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/antimatter-studios/cpami/releases/download/v#{version}/cpami_#{version}_darwin_arm64.tar.gz"
      sha256 "76c1152794fdc1188be86071c601d4eca2221f3ff9d70b5af3e694c956a80ff5"
    end
    on_intel do
      url "https://github.com/antimatter-studios/cpami/releases/download/v#{version}/cpami_#{version}_darwin_amd64.tar.gz"
      sha256 "e8bbda8c3890b7c698545fd8140eef14440cf2d70a87bbe0ef92ed2a960c256f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/antimatter-studios/cpami/releases/download/v#{version}/cpami_#{version}_linux_arm64.tar.gz"
      sha256 "73f6afde921a5ad5a7ff01bb915e5e3faf564803eedaff46af655a1405693eb9"
    end
    on_intel do
      url "https://github.com/antimatter-studios/cpami/releases/download/v#{version}/cpami_#{version}_linux_amd64.tar.gz"
      sha256 "e01fd4aa81cafc6000f6c36ea1b0423adedc2fee2a23cfb17a2003e897780f5d"
    end
  end

  def install
    bin.install "cpami"
  end

  def caveats
    <<~EOS
      cpami needs your gateway's URL and its management key:

        cpami config set gateway-url https://your-gateway.example
        cpami config path      # then put "management-key" in this file with an editor;
                               # `config set` would show it in the process list
        cpami config get       # every setting, its default and what it is for
        cpami health           # checks the key against the gateway

      Setup on every platform: https://github.com/antimatter-studios/cpami/blob/main/docs/install.md
    EOS
  end

  test do
    # `cpami --version` prints "cpami 0.1.2 (<commit>, <date>)".
    assert_match version.to_s, shell_output("#{bin}/cpami --version")
    # A real command that needs no gateway: the config file's path.
    assert_match "cpami", shell_output("#{bin}/cpami config path --config #{testpath}/cpami/config.json")
  end
end
