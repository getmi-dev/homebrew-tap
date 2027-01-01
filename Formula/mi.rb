class Mi < Formula
  desc "Every harness, one interface — terminal UI for coding agent harnesses"
  homepage "https://getmi.dev"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getmi-dev/mi/releases/download/v#{version}/mi-code-#{version}-darwin-arm64.tar.gz"
      sha256 "666a92c01aafe554e6cea7f286607736b26e18c89c62259a2c808539961a4cad"
    end

    on_intel do
      url "https://github.com/getmi-dev/mi/releases/download/v#{version}/mi-code-#{version}-darwin-x64.tar.gz"
      sha256 "241136bb3de397bd8b84a074c6e16847141fd24971ee14ce80b06a47e41a06c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getmi-dev/mi/releases/download/v#{version}/mi-code-#{version}-linux-arm64.tar.gz"
      sha256 "43bb8269ba6ad2d617ddcb64e0326decc7e7c331a3de0ffc58385f43685bc30c"
    end

    on_intel do
      url "https://github.com/getmi-dev/mi/releases/download/v#{version}/mi-code-#{version}-linux-x64.tar.gz"
      sha256 "f5796f8e779f2f4fadab449fd79517be7b80edb7475af649ddde7388654cab0b"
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
