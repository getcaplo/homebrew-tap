class Caplo < Formula
  desc "Command-line interface for Caplo agents, tools, and workspaces"
  homepage "https://app.caplo.si"
  version "0.17.0"

  on_macos do
    on_arm do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.17.0/caplo_0.17.0_darwin_arm64.tar.gz"
      sha256 "ad605bcf681cec897f9554b3cd9da274eb79ace6baafefb2957d80b4559aaf48"
    end
    on_intel do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.17.0/caplo_0.17.0_darwin_amd64.tar.gz"
      sha256 "ba982f6fb630cd8964f3b8b4f8ad89b71ffaac252cfd2c8b23b5b11c0ac2f959"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.17.0/caplo_0.17.0_linux_arm64.tar.gz"
      sha256 "a7bb7c4762414d6094c53dea3b1786d35a495963eb18ea0d3dd8be03a5f276d4"
    end
    on_intel do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.17.0/caplo_0.17.0_linux_amd64.tar.gz"
      sha256 "1f83674315247ff0c8621ac0b409f0e2d0b87e8a7524c32dd9304c4dad9c060b"
    end
  end

  def install
    bin.install "caplo"
  end

  test do
    assert_equal "caplo #{version}", shell_output("#{bin}/caplo --version").strip
    ENV["CAPLO_CONFIG_DIR"] = testpath/"config"
    assert_equal "https://api.caplo.si", shell_output("#{bin}/caplo config get api-url").strip
  end
end
