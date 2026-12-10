# typed: false
# frozen_string_literal: true

# Maintained by this tap, not by the project that ships cpami. Only the version and
# the four checksums are rewritten by "Sync formulae from releases" — everything
# else here is edited by hand. Same shape as ddt: goreleaser asset names.
class Cpami < Formula
  desc "One list of agent accounts behind the CLIProxyAPI gateway, and which to use now"
  homepage "https://github.com/antimatter-studios/cpami"
  version "0.1.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/antimatter-studios/cpami/releases/download/v#{version}/cpami_#{version}_darwin_arm64.tar.gz"
      sha256 "231229c7c5e31bd7a38868ce16680337dedc194deb53f732624377875cfd1d28"
    end
    on_intel do
      url "https://github.com/antimatter-studios/cpami/releases/download/v#{version}/cpami_#{version}_darwin_amd64.tar.gz"
      sha256 "bc6b0528975235bf2da23cb1a6b6c5a94aeb6319f852300725c451b1f3ae471a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/antimatter-studios/cpami/releases/download/v#{version}/cpami_#{version}_linux_arm64.tar.gz"
      sha256 "9e845223bf9cb7a79b497ad7251c940b194bdf912541dea89b67d0ee455cacd7"
    end
    on_intel do
      url "https://github.com/antimatter-studios/cpami/releases/download/v#{version}/cpami_#{version}_linux_amd64.tar.gz"
      sha256 "1fa1dfd3947e98d7e219dc8809cf0d3cb153e6ec6c9965c69fd65f09d1d5ddd3"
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
