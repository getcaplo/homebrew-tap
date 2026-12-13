class Caplo < Formula
  desc "Command-line interface for Caplo agents, tools, and workspaces"
  homepage "https://app.caplo.si"
  version "0.13.1"

  on_macos do
    on_arm do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.13.1/caplo_0.13.1_darwin_arm64.tar.gz"
      sha256 "5ac1091dd2d3046168b4dd514a3641d20365ca8653d5eb85cdd26c50cb55c3fb"
    end
    on_intel do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.13.1/caplo_0.13.1_darwin_amd64.tar.gz"
      sha256 "f41792ff4aca1057989233c4a413862b3ebcf558abc0ed59afa69b15a26cd9e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.13.1/caplo_0.13.1_linux_arm64.tar.gz"
      sha256 "0205b016bd16cca9a6e78d4ce1afaed54bb177eaa13f1d1a95bdf6204b79c678"
    end
    on_intel do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.13.1/caplo_0.13.1_linux_amd64.tar.gz"
      sha256 "10b2b34b874ceb45921d484d767b1469e1de8ae45ae9f0a9cf2da74e2451d374"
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
