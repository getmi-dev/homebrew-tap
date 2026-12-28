class Mi < Formula
  desc "Every harness, one interface — terminal UI for coding agent harnesses"
  homepage "https://getmi.dev"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getmi-dev/mi/releases/download/v#{version}/mi-code-#{version}-darwin-arm64.tar.gz"
      sha256 "bd5604fdfc0e01b412c224ced9ad9cc2f293a535b502977a1295d717e91b0897"
    end

    on_intel do
      url "https://github.com/getmi-dev/mi/releases/download/v#{version}/mi-code-#{version}-darwin-x64.tar.gz"
      sha256 "58675a529a925a19e2cfaee01c47476e1434a3a5050aafbe16973004c5a24529"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getmi-dev/mi/releases/download/v#{version}/mi-code-#{version}-linux-arm64.tar.gz"
      sha256 "fafe8467aa0c638b6fee8fbd4404f2eb3273291c54d3e02928871cb759f5437f"
    end

    on_intel do
      url "https://github.com/getmi-dev/mi/releases/download/v#{version}/mi-code-#{version}-linux-x64.tar.gz"
      sha256 "10476007aebbeda580563f669675de39a3f8915c042447108bf762f8d23f3927"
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
