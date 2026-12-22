class StickMan < Formula
  desc "3D modeler for building figures from points and branches"
  homepage "https://github.com/LynnColeArt/stickman"
  url "https://github.com/LynnColeArt/stickman/releases/download/v0.5.0/stick-man-0.5.0-source.tar.gz"
  sha256 "1b2b15df1418555918fb552f8248fd50173277e00b9cc3b542dd0fc4608a6cf2"
  license "MIT"

  depends_on "pkgconf" => :build
  depends_on arch: :arm64
  depends_on "gtk+3"
  depends_on "librsvg"
  depends_on macos: :tahoe
  depends_on "shared-mime-info"
  depends_on "zstd"

  resource "zig" do
    url "https://ziglang.org/download/0.16.0/zig-aarch64-macos-0.16.0.tar.xz"
    sha256 "b23d70deaa879b5c2d486ed3316f7eaa53e84acf6fc9cc747de152450d401489"
  end

  def install
    ENV["ZIG_GLOBAL_CACHE_DIR"] = buildpath/".zig-global-cache"
    toolchain = buildpath/"zig-toolchain"
    resource("zig").stage(toolchain)
    zig = toolchain/"zig"
    system zig, "build", "-Dtarget=aarch64-macos.26.0", "-Dcpu=apple_m1", "-Doptimize=ReleaseSafe"

    app = libexec/"Stick Man.app"
    macos = app/"Contents/MacOS"
    macos.install "zig-out/bin/stick-man"
    (app/"Contents/Info.plist").write <<~XML
      <?xml version="1.0" encoding="UTF-8"?>
      <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
      <plist version="1.0">
      <dict>
        <key>CFBundleExecutable</key><string>stick-man</string>
        <key>CFBundleIdentifier</key><string>com.lynncoleart.stickman</string>
        <key>CFBundleName</key><string>Stick Man</string>
        <key>CFBundlePackageType</key><string>APPL</string>
        <key>CFBundleShortVersionString</key><string>#{version}</string>
        <key>CFBundleVersion</key><string>#{version}</string>
        <key>LSMinimumSystemVersion</key><string>26.0</string>
      </dict>
      </plist>
    XML
    system "/usr/bin/codesign", "--force", "--sign", "-", app
    bin.install_symlink macos/"stick-man"
    pkgshare.install "examples"
    (prefix/"licenses").install "licenses/zig.txt"
    (prefix/"licenses").install "vendor/scoundrill-geometry/LICENSE" => "scoundrill-geometry.txt"
    (prefix/"licenses").install "vendor/mcp-codec/LICENSE" => "mcp.zig.txt"
    (prefix/"licenses").install "vendor/mcp-codec/UPSTREAM.txt" => "mcp.zig-upstream.txt"
  end

  def caveats
    "Run `stick-man` to open the editor."
  end

  test do
    system bin/"stick-man", "--export", pkgshare/"examples/figure.stick.json", "figure.glb"
    assert_equal "glTF", (testpath/"figure.glb").binread(4)
  end
end
