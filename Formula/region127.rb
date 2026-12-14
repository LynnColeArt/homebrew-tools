class Region127 < Formula
  desc "Local AWS emulator with eight services for development and integration tests"
  homepage "https://github.com/LynnColeArt/region127"
  url "https://github.com/LynnColeArt/region127/releases/download/v0.1.0/region127-0.1.0-source.tar.gz"
  sha256 "bbb9cd7c1e2e1b9d8b15f80d60f7d450c877fac6d7df4be495c05ca7508ed280"

  # Keep the compiler at the version used by the tagged source, including on Intel Macs.
  on_macos do
    on_arm do
      resource "zig" do
        url "https://ziglang.org/download/0.16.0/zig-aarch64-macos-0.16.0.tar.xz"
        sha256 "b23d70deaa879b5c2d486ed3316f7eaa53e84acf6fc9cc747de152450d401489"
      end
    end
    on_intel do
      resource "zig" do
        url "https://ziglang.org/download/0.16.0/zig-x86_64-macos-0.16.0.tar.xz"
        sha256 "0387557ed1877bc6a2e1802c8391953baddba76081876301c522f52977b52ba7"
      end
    end
  end

  on_linux do
    on_arm do
      resource "zig" do
        url "https://ziglang.org/download/0.16.0/zig-aarch64-linux-0.16.0.tar.xz"
        sha256 "ea4b09bfb22ec6f6c6ceac57ab63efb6b46e17ab08d21f69f3a48b38e1534f17"
      end
    end
    on_intel do
      resource "zig" do
        url "https://ziglang.org/download/0.16.0/zig-x86_64-linux-0.16.0.tar.xz"
        sha256 "70e49664a74374b48b51e6f3fdfbf437f6395d42509050588bd49abe52ba3d00"
      end
    end
  end

  def install
    ENV["ZIG_GLOBAL_CACHE_DIR"] = buildpath/".zig-global-cache"
    toolchain = buildpath/"zig-toolchain"
    resource("zig").stage(toolchain)
    system toolchain/"zig", "build", "install", "migration-tool", "-Doptimize=ReleaseSafe"
    bin.install "zig-out/bin/region127", "zig-out/bin/region127-import-go"
    doc.install "NOTICE.md"
  end

  test do
    assert_match "GO_DATA_DIR", shell_output("#{bin}/region127-import-go --help 2>&1")
    port = free_port
    url = "http://127.0.0.1:#{port}/books"
    pid = spawn bin/"region127", "serve", "-addr", "127.0.0.1:#{port}"
    begin
      system "curl", "-fsS", "--retry", "5", "--retry-connrefused", "--retry-delay", "1", "-X", "PUT", url
      system "curl", "-fsS", "-X", "PUT", "--data-binary", "hello", "#{url}/title"
      assert_equal "hello", shell_output("curl -fsS #{url}/title")
    ensure
      Process.kill "TERM", pid
      Process.wait pid
    end
  end
end
