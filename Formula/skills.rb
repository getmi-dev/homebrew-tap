class Skills < Formula
  desc "Harness-agnostic CLI for coding agent analytics, setup hygiene, and Skills"
  homepage "https://skills.getmi.dev"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getmi-dev/skills/releases/download/v#{version}/skills-#{version}-darwin-arm64.tar.gz"
      sha256 "92c49393059d43caa4a12fba62226f50efbc1fa60d6d29b10f402482b47ae85a"
    end

    on_intel do
      url "https://github.com/getmi-dev/skills/releases/download/v#{version}/skills-#{version}-darwin-x64.tar.gz"
      sha256 "d67539dfc3461f5f7e62e1288a3d84fdb12ab8a25322a59f7450350cff754be6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getmi-dev/skills/releases/download/v#{version}/skills-#{version}-linux-arm64.tar.gz"
      sha256 "42f91612f76d696e1a6e905212ee47408812b79b702ed7b901f78ff3caeb9dc3"
    end

    on_intel do
      url "https://github.com/getmi-dev/skills/releases/download/v#{version}/skills-#{version}-linux-x64.tar.gz"
      sha256 "f5b7bd2dcc9b1478f2df13cbd35a4323707378ed33a50da0d8ae6bb160490692"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"skills"
    bin.install_symlink libexec/"skills" => "mi-skills"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skills --version")
  end
end
