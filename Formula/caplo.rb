class Caplo < Formula
  desc "Command-line interface for Caplo agents, tools, and workspaces"
  homepage "https://app.caplo.si"
  version "0.16.0"

  on_macos do
    on_arm do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.16.0/caplo_0.16.0_darwin_arm64.tar.gz"
      sha256 "96b7b2c0b9c38040a43136febe068582e79068e76fddc5429d32021b0c913d88"
    end
    on_intel do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.16.0/caplo_0.16.0_darwin_amd64.tar.gz"
      sha256 "d87315731d48b5d7712dfb93b372aacf8d2098b9c0486d265083c52fa4229e66"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.16.0/caplo_0.16.0_linux_arm64.tar.gz"
      sha256 "7dbf80a04181aaf8af1674995d4332798e76888ef5fc856e6abddc6731c064d7"
    end
    on_intel do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.16.0/caplo_0.16.0_linux_amd64.tar.gz"
      sha256 "30ecf66fbfa16eac1ad42954197b4d5e75b85fb3b85309b989a6c540c5db99b7"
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
