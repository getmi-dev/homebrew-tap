class Mi < Formula
  desc "Every harness, one interface — terminal UI for coding agent harnesses"
  homepage "https://getmi.dev"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getmi-dev/mi/releases/download/v#{version}/mi-code-#{version}-darwin-arm64.tar.gz"
      sha256 "c33ef5f96e91709c475a882d0a4e6800912ef2b03990a22e359669e4f5e93a81"
    end

    on_intel do
      url "https://github.com/getmi-dev/mi/releases/download/v#{version}/mi-code-#{version}-darwin-x64.tar.gz"
      sha256 "53b1dfafd6e9f210eaa3cba4604936d2c1f89292ca08d4ea788967881c857bba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getmi-dev/mi/releases/download/v#{version}/mi-code-#{version}-linux-arm64.tar.gz"
      sha256 "d4ebd48fbab9139eabcad297ce9e70f4db7591d1f99a75a95466e6db9b10c355"
    end

    on_intel do
      url "https://github.com/getmi-dev/mi/releases/download/v#{version}/mi-code-#{version}-linux-x64.tar.gz"
      sha256 "f0c4534fbb803ad26e487fd7e34900cf26f0858ada66793a31c1c70be98cd99d"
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
