# typed: false
# frozen_string_literal: true

# Maintained by this tap, not by the project that ships cpami. Only the version and
# the four checksums are rewritten by "Sync formulae from releases" — everything
# else here is edited by hand. Same shape as ddt: goreleaser asset names.
class Cpami < Formula
  desc "One list of agent accounts behind the CLIProxyAPI gateway, and which to use now"
  homepage "https://github.com/antimatter-studios/cpami"
  version "0.1.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/antimatter-studios/cpami/releases/download/v#{version}/cpami_#{version}_darwin_arm64.tar.gz"
      sha256 "5f9d2beb1b01e9067e6bcd383b831765dbb97fd4ac165c2550ed52c52e96d16f"
    end
    on_intel do
      url "https://github.com/antimatter-studios/cpami/releases/download/v#{version}/cpami_#{version}_darwin_amd64.tar.gz"
      sha256 "866fc6ffb30800b7acc2a022a023e8763bd78736fb0138262a41e918249cf003"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/antimatter-studios/cpami/releases/download/v#{version}/cpami_#{version}_linux_arm64.tar.gz"
      sha256 "abc9477eb6bba6c70b85fc88910feca124696cd9f5c2b901d80d1d8f2eb45965"
    end
    on_intel do
      url "https://github.com/antimatter-studios/cpami/releases/download/v#{version}/cpami_#{version}_linux_amd64.tar.gz"
      sha256 "5e0d8019afff581f7a2118801b021d5fe476d751622a1d8e44cbf94e0831832c"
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
