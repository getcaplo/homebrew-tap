class Caplo < Formula
  desc "Command-line interface for Caplo agents, tools, and workspaces"
  homepage "https://app.caplo.si"
  version "0.14.0"

  on_macos do
    on_arm do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.14.0/caplo_0.14.0_darwin_arm64.tar.gz"
      sha256 "59281cd9e66f6f402a075a73ec151e0f7ab7a948b7721c6d7209630920bcd2de"
    end
    on_intel do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.14.0/caplo_0.14.0_darwin_amd64.tar.gz"
      sha256 "d5de2d7a7642d68d851cc9417965b8680cbe9582ba845b5cd681424532742382"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.14.0/caplo_0.14.0_linux_arm64.tar.gz"
      sha256 "70ccfcfe4ac75e4210bd61a575a8807bce19be004eff4635cd2565f4e41be0f3"
    end
    on_intel do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.14.0/caplo_0.14.0_linux_amd64.tar.gz"
      sha256 "627a7508bf7240563b512e432247ce999373f0dfe8816e9cb909e0dbfcb970d3"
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
