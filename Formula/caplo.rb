class Caplo < Formula
  desc "Command-line interface for Caplo agents, tools, and workspaces"
  homepage "https://app.caplo.si"
  version "0.12.0"

  on_macos do
    on_arm do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.12.0/caplo_0.12.0_darwin_arm64.tar.gz"
      sha256 "f8759726b314592ea09a116ffdbedaea2bee5b91de448493dc53be1a5586087b"
    end
    on_intel do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.12.0/caplo_0.12.0_darwin_amd64.tar.gz"
      sha256 "7515563afab78994a9c3e70c1ed7706742b6101482f33fbeb953b05e46ba9732"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.12.0/caplo_0.12.0_linux_arm64.tar.gz"
      sha256 "699ba468e5655a71a5f85a2a40563ee8cdd50bc93c7d1fe7815cafa67a638d3c"
    end
    on_intel do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.12.0/caplo_0.12.0_linux_amd64.tar.gz"
      sha256 "a34e9908c43b830bffba7218a85838e563473a3c80edc1a7695888a10508a7d3"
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
