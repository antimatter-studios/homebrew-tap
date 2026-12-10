# typed: false
# frozen_string_literal: true

# Maintained by this tap, not by the project that ships cpami. Only the version and
# the four checksums are rewritten by "Sync formulae from releases" — everything
# else here is edited by hand. Same shape as ddt: goreleaser asset names.
class Cpami < Formula
  desc "One list of agent accounts behind the CLIProxyAPI gateway, and which to use now"
  homepage "https://github.com/antimatter-studios/cpami"
  version "0.1.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/antimatter-studios/cpami/releases/download/v#{version}/cpami_#{version}_darwin_arm64.tar.gz"
      sha256 "a17ec4e00484dc876b6ab89c4d3fa634f05855d79e1b987dd70e015074ee8dc4"
    end
    on_intel do
      url "https://github.com/antimatter-studios/cpami/releases/download/v#{version}/cpami_#{version}_darwin_amd64.tar.gz"
      sha256 "51b07bbdaabe2157d9fe0e7dd995e324afa3239b129c353702de77def148b2b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/antimatter-studios/cpami/releases/download/v#{version}/cpami_#{version}_linux_arm64.tar.gz"
      sha256 "d757cb6d82e0982f72b2e6baa0543cf1f8700a0f3eb3cff50bae997826ed34d2"
    end
    on_intel do
      url "https://github.com/antimatter-studios/cpami/releases/download/v#{version}/cpami_#{version}_linux_amd64.tar.gz"
      sha256 "5cc52daa9b99461606970667b30dd7e33eda8ac56c0978e55dcf645c702b6a44"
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
