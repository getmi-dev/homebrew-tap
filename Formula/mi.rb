class Mi < Formula
  desc "Every harness, one interface — terminal UI for coding agent harnesses"
  homepage "https://getmi.dev"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getmi-dev/mi/releases/download/v#{version}/mi-code-#{version}-darwin-arm64.tar.gz"
      sha256 "94474cf316fb873d2901a1df580ba5140ce8c4a9f77c1284564dc11b75dd2d2f"
    end

    on_intel do
      url "https://github.com/getmi-dev/mi/releases/download/v#{version}/mi-code-#{version}-darwin-x64.tar.gz"
      sha256 "72a26092256472279cd5e8a16400401d098a0e742849aaaff0f7f97787e42fc1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getmi-dev/mi/releases/download/v#{version}/mi-code-#{version}-linux-arm64.tar.gz"
      sha256 "4b90e38cd1c8be39d55b4fb35b2b40ab565359ba024941db9d09c0c4f7536671"
    end

    on_intel do
      url "https://github.com/getmi-dev/mi/releases/download/v#{version}/mi-code-#{version}-linux-x64.tar.gz"
      sha256 "de1acf73bc3ddb2c198acd76eaa496a048f5179c69b4c0c1a59ca16d87b59839"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"mi"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mi --version")
  end
end
