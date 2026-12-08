class Kr < Formula
  desc "Build and test Apple projects with shared machine resource queues"
  homepage "https://github.com/bulai0408/homebrew-tap"
  url "https://github.com/bulai0408/homebrew-tap/releases/download/v0.1.7/kr-0.1.7-aarch64-apple-darwin.tar.gz"
  version "0.1.7"
  sha256 "79b16968c280ebb7e1765dcb7a3ce6f02ba59069b509ca96ffc931e1ee9389a9"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "kr"
  end

  test do
    assert_equal "kr #{version}", shell_output("#{bin}/kr --version").strip
    assert_match "build and test Apple projects", shell_output("#{bin}/kr skill")
  end
end
