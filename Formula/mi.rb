class Mi < Formula
  desc "Every harness, one interface — terminal UI for coding agent harnesses"
  homepage "https://getmi.dev"
  version "0.2.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getmi-dev/mi/releases/download/v#{version}/mi-code-#{version}-darwin-arm64.tar.gz"
      sha256 "3eb0b54dc6d25f8f2b7ba885a90ea9a9b35b93f0469f462acdf31345d9a654fb"
    end

    on_intel do
      url "https://github.com/getmi-dev/mi/releases/download/v#{version}/mi-code-#{version}-darwin-x64.tar.gz"
      sha256 "a4e87e89ff202f717b2bead4f5f2b19ddf72c45ae6b39fabedaf2f858be46c6b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getmi-dev/mi/releases/download/v#{version}/mi-code-#{version}-linux-arm64.tar.gz"
      sha256 "4562be0482d92c0aa23e6fa9ec18371865b10f3568d02b0d1f2d6f5d936f6787"
    end

    on_intel do
      url "https://github.com/getmi-dev/mi/releases/download/v#{version}/mi-code-#{version}-linux-x64.tar.gz"
      sha256 "e08f6ba9b501f13355b20f47b0331a868a84ccf83f5ca52ece88734da5ecc1f3"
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
