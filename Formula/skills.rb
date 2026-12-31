class Skills < Formula
  desc "Harness-agnostic CLI for coding agent analytics, setup hygiene, and Skills"
  homepage "https://skills.getmi.dev"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getmi-dev/skills/releases/download/v#{version}/skills-#{version}-darwin-arm64.tar.gz"
      sha256 "94c44334a802c5282f7a1fe33655610632220a8b240e315fa540de9100ea2b2a"
    end

    on_intel do
      url "https://github.com/getmi-dev/skills/releases/download/v#{version}/skills-#{version}-darwin-x64.tar.gz"
      sha256 "b2dbc1530f23aaee58020687dcf1b9be2782e932de5134e993b06c1c3d4b9678"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getmi-dev/skills/releases/download/v#{version}/skills-#{version}-linux-arm64.tar.gz"
      sha256 "5d87a2c87c516dddb16d45c0d79739aeea4b135c7d041a35a8bee899097b8676"
    end

    on_intel do
      url "https://github.com/getmi-dev/skills/releases/download/v#{version}/skills-#{version}-linux-x64.tar.gz"
      sha256 "6db81220c20ceb185900ca118997f89d87b8c662f982554d70f73e0e35ba773c"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"skills"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skills --version")
  end
end
