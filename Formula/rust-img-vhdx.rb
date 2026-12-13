# typed: false
# frozen_string_literal: true

# Its shape is .github/driver-formula/template.rb; CI checks it still is.
class RustImgVhdx < Formula
  desc "Pure-Rust VHDX disk image tools"
  homepage "https://github.com/antimatter-studios/rust-img-vhdx"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/antimatter-studios/rust-img-vhdx/releases/download/v#{version}/rust-img-vhdx-#{version}-darwin-arm64.tar.gz"
      sha256 "14d0048806410f92fe0d259faf7abc4d72592b82db462b4e0eb7c1b2f231ed78"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/antimatter-studios/rust-img-vhdx/releases/download/v#{version}/rust-img-vhdx-#{version}-linux-x86_64.tar.gz"
      sha256 "094c33a9f4f4e6c8a058a4a02e3059b5bd6c8d6a54a91bff922ca2609fd961d1"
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
