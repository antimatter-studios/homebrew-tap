# typed: false
# frozen_string_literal: true

# Its shape is .github/driver-formula/template.rb; CI checks it still is.
class RustFsBcachefs < Formula
  desc "Pure-Rust Bcachefs filesystem tools"
  homepage "https://github.com/antimatter-studios/rust-fs-bcachefs"
  version "0.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/antimatter-studios/rust-fs-bcachefs/releases/download/v#{version}/rust-fs-bcachefs-#{version}-darwin-arm64.tar.gz"
      sha256 "336c3e10520868998bb2628afb195be0278622d54149eb4af31b0876421a0b85"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/antimatter-studios/rust-fs-bcachefs/releases/download/v#{version}/rust-fs-bcachefs-#{version}-linux-x86_64.tar.gz"
      sha256 "46f43ae42958fd53cc3929305038e497f9fc27c4ad36b19765ff758899c5e5a0"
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
    notes = opt_prefix/"share/rust-fs-bcachefs/CAVEATS"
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
    assert_predicate bin/"fs.bcachefs", :executable?
    assert_predicate bin/"fsck.bcachefs", :executable?
  end
end
