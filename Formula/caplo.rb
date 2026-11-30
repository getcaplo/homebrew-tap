class Caplo < Formula
  desc "Command-line interface for Caplo agents, tools, and workspaces"
  homepage "https://app.caplo.si"
  version "0.10.1"

  on_macos do
    on_arm do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.10.1/caplo_0.10.1_darwin_arm64.tar.gz"
      sha256 "6312419e48c7632c6c71768c3000adc0e6e81c3975bf91da971aa0191f685091"
    end
    on_intel do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.10.1/caplo_0.10.1_darwin_amd64.tar.gz"
      sha256 "28b33ef4eab2560275a865c0af7bb18a8c32daca2a062c9452bd1ee92eb089e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.10.1/caplo_0.10.1_linux_arm64.tar.gz"
      sha256 "982dcea5cc8e6b34e760b93eb302daad726cadd48dd6f72cec7dec0d87de9e2c"
    end
    on_intel do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.10.1/caplo_0.10.1_linux_amd64.tar.gz"
      sha256 "4a76f836d8798098ad9a227830a68b4f910448708426dd72ee4d226f28fb5292"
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
