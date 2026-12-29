class Rattlebell < Formula
  desc "Package manager of the language Rattle"
  homepage "https://rattlebell.com"
  url "https://registry.npmjs.org/rattlebell/-/rattlebell-0.14.0.tgz"
  sha256 "151066b6a39794c1d083a8837d531ea4066c69605a3fa3d0e7d26f6eb9512a93"
  license "Apache-2.0"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/bell --version").strip
    assert_equal version.to_s, shell_output("#{bin}/b --version").strip
    assert_equal version.to_s, shell_output("#{bin}/rattlebell --version").strip
  end
end
