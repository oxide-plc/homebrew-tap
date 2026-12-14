class Oxideplc < Formula
  desc "Compile bounded Rust into experimental PLC source"
  homepage "https://github.com/oxide-plc/oxide-plc"
  url "https://github.com/oxide-plc/oxide-plc/archive/3e53e782573e64272a6561d48cb2d864f4f6a3d3839245cee1e3556dac772d28.tar.gz"
  version "1.0.0-alpha.1"
  sha256 "b74b4a881ecd6ca9de621d32c74d9403bfab0523e48de89e7e413118754df991"
  license "Apache-2.0"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/oxideplc-cli")
    pkgshare.install "LICENSE", "NOTICE", "THIRD_PARTY_NOTICES.md"
  end

  test do
    assert_equal "oxideplc 1.0.0-alpha.1", shell_output("#{bin}/oxideplc --version").strip
    (testpath/"input.rs").write "pub fn gate(a: bool, b: bool) -> bool { a && b }"
    system bin/"oxideplc", "build", "input.rs", "--target", "s7-1500", "--output", "output.scl"
    assert_match "FUNCTION", (testpath/"output.scl").read
    (testpath/"invalid.rs").write "fn f() -> bool { f() }"
    assert_match "OXIDE-E0008", shell_output("#{bin}/oxideplc check invalid.rs --target s7-1500 2>&1", 1)
  end
end
