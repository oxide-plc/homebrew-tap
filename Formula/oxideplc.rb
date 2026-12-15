class Oxideplc < Formula
  desc "Compile bounded Rust into experimental PLC source"
  homepage "https://github.com/oxide-plc/oxide-plc"
  url "https://github.com/oxide-plc/oxide-plc/archive/e13d11accb442c27e2ff980440db8c42099e3b8915bf3833f20fc30b05486833.tar.gz"
  version "1.0.0-alpha.3"
  sha256 "80e9ffbf3fe1422372630b94c2c8edb4062656c708cab00257712aa46b77cd1f"
  license "Apache-2.0"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/oxideplc-cli")
    pkgshare.install "LICENSE", "NOTICE", "THIRD_PARTY_NOTICES.md"
  end

  test do
    assert_equal "oxideplc 1.0.0-alpha.3", shell_output("#{bin}/oxideplc --version").strip
    (testpath/"input.rs").write "pub fn gate(a: bool, b: bool) -> bool { a && b }"
    system bin/"oxideplc", "build", "input.rs", "--target", "s7-1500", "--output", "output.scl"
    assert_match "FUNCTION", (testpath/"output.scl").read
    (testpath/"invalid.rs").write "fn f() -> bool { f() }"
    assert_match "OXIDE-E0008", shell_output("#{bin}/oxideplc check invalid.rs --target s7-1500 2>&1", 1)
  end
end
