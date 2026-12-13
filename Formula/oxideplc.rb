class Oxideplc < Formula
  desc "Compile bounded Rust into experimental PLC source"
  homepage "https://github.com/oxide-plc/oxide-plc"
  url "https://github.com/oxide-plc/oxide-plc/archive/332a84d7503f12e2efa37c6cc1c2688b562976e780bf96c56532d3ae31631d8c.tar.gz"
  version "1.0.0-alpha"
  sha256 "428058cc2e86e3ec7ce3125c14435b38bc237538e02266207063f16e6b0b33da"
  license "Apache-2.0"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/oxideplc-cli")
    pkgshare.install "LICENSE", "NOTICE", "THIRD_PARTY_NOTICES.md"
  end

  test do
    assert_match "oxideplc 1.0.0-alpha", shell_output("#{bin}/oxideplc --version")
    (testpath/"input.rs").write "pub fn gate(a: bool, b: bool) -> bool { a && b }"
    system bin/"oxideplc", "build", "input.rs", "--target", "s7-1500", "--output", "output.scl"
    assert_match "FUNCTION", (testpath/"output.scl").read
    (testpath/"invalid.rs").write "fn f() -> bool { f() }"
    assert_match "OXIDE-E0008", shell_output("#{bin}/oxideplc check invalid.rs --target s7-1500 2>&1", 1)
  end
end
