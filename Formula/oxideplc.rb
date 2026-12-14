class Oxideplc < Formula
  desc "Compile bounded Rust into experimental PLC source"
  homepage "https://github.com/oxide-plc/oxide-plc"
  url "https://github.com/oxide-plc/oxide-plc/archive/00748f5d2f1498545b01417a7b4aa2fb9995f3a299370cf34c904732c5541cbf.tar.gz"
  version "1.0.0-alpha.2"
  sha256 "0d92c7af780c417d03353b114bc96d9c2dfaa38783822d064567e6ec72c0bad9"
  license "Apache-2.0"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/oxideplc-cli")
    pkgshare.install "LICENSE", "NOTICE", "THIRD_PARTY_NOTICES.md"
  end

  test do
    assert_equal "oxideplc 1.0.0-alpha.2", shell_output("#{bin}/oxideplc --version").strip
    (testpath/"input.rs").write "pub fn gate(a: bool, b: bool) -> bool { a && b }"
    system bin/"oxideplc", "build", "input.rs", "--target", "s7-1500", "--output", "output.scl"
    assert_match "FUNCTION", (testpath/"output.scl").read
    (testpath/"invalid.rs").write "fn f() -> bool { f() }"
    assert_match "OXIDE-E0008", shell_output("#{bin}/oxideplc check invalid.rs --target s7-1500 2>&1", 1)
  end
end
