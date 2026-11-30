class Caplo < Formula
  desc "Command-line interface for Caplo agents, tools, and workspaces"
  homepage "https://app.caplo.si"
  version "0.10.3"

  on_macos do
    on_arm do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.10.3/caplo_0.10.3_darwin_arm64.tar.gz"
      sha256 "093d510ab1d89dacb4af65ac407787b3d663cae0942d6fbc9b14b4345d956285"
    end
    on_intel do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.10.3/caplo_0.10.3_darwin_amd64.tar.gz"
      sha256 "f721541664f889b70a38a5ab1e18543ae3cf06b4b145598523a4229213de1241"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.10.3/caplo_0.10.3_linux_arm64.tar.gz"
      sha256 "3c21dc55d8db2d068f8b2d48763c92fd9b89799ca904265e2a02cb59f1718eed"
    end
    on_intel do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.10.3/caplo_0.10.3_linux_amd64.tar.gz"
      sha256 "68e1d8baea920de677c400f8c1819883848340c28a58724968c9172ebdf5e76a"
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
