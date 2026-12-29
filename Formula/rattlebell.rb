class Rattlebell < Formula
  desc "Package manager of the language Rattle"
  homepage "https://rattlebell.com"
  url "https://registry.npmjs.org/rattlebell/-/rattlebell-0.15.0.tgz"
  sha256 "f638d7a63f0574933912ac58d4e113293d716345cf3652c572d7a8a3c8cbd4ef"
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
