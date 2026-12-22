# typed: false
# frozen_string_literal: true

# Its shape is .github/driver-formula/template.rb; CI checks it still is.
class RustFsExfat < Formula
  desc "Pure-Rust exFAT filesystem tools"
  homepage "https://github.com/antimatter-studios/rust-fs-exfat"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/antimatter-studios/rust-fs-exfat/releases/download/v#{version}/rust-fs-exfat-#{version}-darwin-arm64.tar.gz"
      sha256 "cb72fa18a6b1c514ce5a167ef401323afdbd9ca7dddf84bffb527789ce3c5862"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/antimatter-studios/rust-fs-exfat/releases/download/v#{version}/rust-fs-exfat-#{version}-linux-x86_64.tar.gz"
      sha256 "bc9818e957c34e2a2c8b4264c6d6892d0f145c5ba9e431d3026acb72742d9c30"
    end
  end

  def install
    # A release made before the prefix layout ships its tools at the top
    # level; they belong in bin/.
    unless File.directory?("bin")
      mkdir "bin"
      mv Dir["*"].select { |f| File.file?(f) && File.executable?(f) }, "bin"
    end
    prefix.install Dir["*"]
  end

  def caveats
    notes = opt_prefix/"share/rust-fs-exfat/CAVEATS"
    notes.read if notes.exist?
  end

  test do
    # Every tool names itself, its package and this version, so none can be
    # mistaken for a same-named tool from another package.
    tools = bin.children
    refute_empty tools
    tools.each do |tool|
      name = Regexp.escape(tool.basename.to_s)
      assert_match(/\A#{name} \(\S+\) #{Regexp.escape(version.to_s)}\Z/,
                   shell_output("#{tool} --version").strip)
    end

    # Specific to this formula:
  end
end
