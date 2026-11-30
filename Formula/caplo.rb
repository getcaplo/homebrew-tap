class Caplo < Formula
  desc "Command-line interface for Caplo agents, tools, and workspaces"
  homepage "https://app.caplo.si"
  version "0.10.2"

  on_macos do
    on_arm do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.10.2/caplo_0.10.2_darwin_arm64.tar.gz"
      sha256 "d7538f1a1752746f73d5e222d3353ba89741423c0bb39c8df5ea0e9a5873037d"
    end
    on_intel do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.10.2/caplo_0.10.2_darwin_amd64.tar.gz"
      sha256 "7ad7063fc3cc40f641f26536382859c94d2771d087f1fba3344ed7aec7fead90"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.10.2/caplo_0.10.2_linux_arm64.tar.gz"
      sha256 "2be5926169750189a3fb16e24acab11268311f5a02abadbf412bb91649337af8"
    end
    on_intel do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.10.2/caplo_0.10.2_linux_amd64.tar.gz"
      sha256 "5127bc3ed1ccac10669f00b5ab10d939e22c468fd2025a33a0ca6044592c709f"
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
