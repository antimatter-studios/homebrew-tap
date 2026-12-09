# typed: false
# frozen_string_literal: true

# Maintained by this tap, not by the project that ships cpami. Only the version and
# the four checksums are rewritten by "Sync formulae from releases" — everything
# else here is edited by hand. Same shape as ddt: goreleaser asset names.
class Cpami < Formula
  desc "One list of agent accounts behind the CLIProxyAPI gateway, and which to use now"
  homepage "https://github.com/antimatter-studios/cpami"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/antimatter-studios/cpami/releases/download/v#{version}/cpami_#{version}_darwin_arm64.tar.gz"
      sha256 "9fa2ce05a2de862307760330f769deda4c96d31bb62d43b4dc6551b3e109edec"
    end
    on_intel do
      url "https://github.com/antimatter-studios/cpami/releases/download/v#{version}/cpami_#{version}_darwin_amd64.tar.gz"
      sha256 "36f77f3bfaa711071e58040cd06d3bc2bbb9692c737b82dfa80249deb7584dd9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/antimatter-studios/cpami/releases/download/v#{version}/cpami_#{version}_linux_arm64.tar.gz"
      sha256 "1ddf424f37fec5d0b2d30e154e6d8146ff98e6c852d9168c7e155b52ee262d7f"
    end
    on_intel do
      url "https://github.com/antimatter-studios/cpami/releases/download/v#{version}/cpami_#{version}_linux_amd64.tar.gz"
      sha256 "1e792fd3b1d146ad00282b9013019df31f16ce1aaa018c0edf8140a08b93cbe9"
    end
  end

  def install
    bin.install "cpami"
  end

  def caveats
    <<~EOS
      cpami needs the gateway's management key. Put it in the config file with an
      editor (not `cpami config set`, which shows it in the process list):

        cpami config path      # where the file is
        cpami config list      # what cpami sees; the key shows as "set"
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
