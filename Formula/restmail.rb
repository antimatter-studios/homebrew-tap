# typed: false
# frozen_string_literal: true

class Restmail < Formula
  desc "Manage a rest-mail server through its public API"
  homepage "https://github.com/rest-mail/rest-mail-server"
  version "0.28.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rest-mail/rest-mail-server/releases/download/v#{version}/restmail_#{version}_darwin_arm64.tar.gz"
      sha256 "66ee2dfe9a569e9a3a9a0144647cbd1db0e0b2a8dbabb34cae7aee20b9100cf9"
    end
    on_intel do
      url "https://github.com/rest-mail/rest-mail-server/releases/download/v#{version}/restmail_#{version}_darwin_amd64.tar.gz"
      sha256 "e33b7492a9d4e09d8e24c82b46648b9ab0a572f6a5fcaef2ec829af95b016a10"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rest-mail/rest-mail-server/releases/download/v#{version}/restmail_#{version}_linux_arm64.tar.gz"
      sha256 "463f30523eb8aee531b5d266b944385153945b6725d2e224d6047d1f780ccdac"
    end
    on_intel do
      url "https://github.com/rest-mail/rest-mail-server/releases/download/v#{version}/restmail_#{version}_linux_amd64.tar.gz"
      sha256 "e7ca6139d39cf7cb269cd59dc016aa00532ca323e7af3bc6e666872b840a6a8f"
    end
  end

  def install
    bin.install "restmail"
  end

  def caveats
    <<~EOS
      restmail talks to a server over its public API and nothing else: it is
      told a server by its address, and knows nothing about how that server was
      installed.

        restmail status --server https://mail.example.com

      shows whether the server responds and which version it runs.

      Release notes: https://github.com/rest-mail/rest-mail-server/releases/tag/v#{version}
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/restmail version")

    command = "#{bin}/restmail sign-in-link --server https://mail.example.com " \
              "--address admin@example.com --json"
    password = "formula-test-password"
    link = pipe_output("#{command} --show-secret", password, 0)
    assert_match "rest-mail.com/setup#", link
    assert_match password, link

    quiet = pipe_output(command, password, 0)
    assert_match '"link_redacted":true', quiet
    refute_match password, quiet

    # An unknown command is refused by name, rather than opening the console.
    assert_match "there is no \"nope\" command", shell_output("#{bin}/restmail nope 2>&1", 2)
  end
end
