class Caplo < Formula
  desc "Command-line interface for Caplo agents, tools, and workspaces"
  homepage "https://app.caplo.si"
  version "0.10.0"

  on_macos do
    on_arm do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.10.0/caplo_0.10.0_darwin_arm64.tar.gz"
      sha256 "9928fa79c11c5b1df7a93fa60a55eef497b6dc71cbe86d83a999b1f819a54edd"
    end
    on_intel do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.10.0/caplo_0.10.0_darwin_amd64.tar.gz"
      sha256 "ee6320fee3e7594e6b7450549a5d5bb3162e06d68b751dad5629150001017ca7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.10.0/caplo_0.10.0_linux_arm64.tar.gz"
      sha256 "61648d869e340c8fd2ace6c88f65c9f0d17552bf9180c7dc69f5aca8539729c9"
    end
    on_intel do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.10.0/caplo_0.10.0_linux_amd64.tar.gz"
      sha256 "f41cca94c22adb73a07c35adbdf3e18b0175c5751bbb4be442a7365f75e5fed7"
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
