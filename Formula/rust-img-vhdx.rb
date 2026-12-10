# typed: false
# frozen_string_literal: true

# Its shape is .github/driver-formula/template.rb; CI checks it still is.
class RustImgVhdx < Formula
  desc "Pure-Rust VHDX disk image tools"
  homepage "https://github.com/antimatter-studios/rust-img-vhdx"
  version "0.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/antimatter-studios/rust-img-vhdx/releases/download/v#{version}/rust-img-vhdx-#{version}-darwin-arm64.tar.gz"
      sha256 "1706fd19e9768342abef4ec07c4928dd409afa3b7d1162a5c0667be00ced682f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/antimatter-studios/rust-img-vhdx/releases/download/v#{version}/rust-img-vhdx-#{version}-linux-x86_64.tar.gz"
      sha256 "d802e8fb71789a8f6509318898f0998eead67922e57586e1e086814160b08dcb"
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
    notes = opt_prefix/"share/rust-img-vhdx/CAVEATS"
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
    image = testpath/"not.vhdx"
    File.binwrite(image, "\0" * 4096)
    # A file without the VHDX file identifier is refused, status 1.
    assert_match "not a VHDX image", shell_output("#{bin}/img.vhdx #{image} get 2>&1", 1)
  end
end
