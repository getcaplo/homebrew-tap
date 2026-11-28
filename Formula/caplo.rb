class Caplo < Formula
  desc "Command-line interface for Caplo agents, tools, and workspaces"
  homepage "https://app.caplo.si"
  version "0.9.0"

  on_macos do
    on_arm do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.9.0/caplo_0.9.0_darwin_arm64.tar.gz"
      sha256 "869aa681e766c051a110d3de2425c3aa88d098c499a866706c6d8174d82aaedd"
    end
    on_intel do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.9.0/caplo_0.9.0_darwin_amd64.tar.gz"
      sha256 "b44b74bab3df2db8b2fe4ad2818783447eb1c8556db2ae3a96ca8bdb5e1fcb40"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.9.0/caplo_0.9.0_linux_arm64.tar.gz"
      sha256 "73e24d9e5bd749563742aa9e661a5190d8a3c1c1aed1de746230994ea258b4b9"
    end
    on_intel do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.9.0/caplo_0.9.0_linux_amd64.tar.gz"
      sha256 "f583f5e8966e73c7f87324487bd710a92cf9cb67a8b8dc6ed9a3d83847e72ce0"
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
