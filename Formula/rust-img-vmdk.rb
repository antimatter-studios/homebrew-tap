# typed: false
# frozen_string_literal: true

# Its shape is .github/driver-formula/template.rb; CI checks it still is.
class RustImgVmdk < Formula
  desc "Pure-Rust VMDK disk image tools"
  homepage "https://github.com/antimatter-studios/rust-img-vmdk"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/antimatter-studios/rust-img-vmdk/releases/download/v#{version}/rust-img-vmdk-#{version}-darwin-arm64.tar.gz"
      sha256 "87e0bb06a445fe8abede70845eeee6a297a64c76f8066000a024ced3ad5ab7b1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/antimatter-studios/rust-img-vmdk/releases/download/v#{version}/rust-img-vmdk-#{version}-linux-x86_64.tar.gz"
      sha256 "f4efa45db0988dee0f3cf2a7bd2ca84f4548ba3454d3d1815b345546a6b033a4"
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
    notes = opt_prefix/"share/rust-img-vmdk/CAVEATS"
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
    # The library has no image creator: create answers not implemented, status 3,
    # and makes no file.
    new = testpath/"new.vmdk"
    assert_match "not implemented", shell_output("#{bin}/img.vmdk #{new} create 8M 2>&1", 3)
    refute_path_exists new
  end
end
