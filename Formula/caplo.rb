class Caplo < Formula
  desc "Command-line interface for Caplo agents, tools, and workspaces"
  homepage "https://app.caplo.si"
  version "0.13.0"

  on_macos do
    on_arm do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.13.0/caplo_0.13.0_darwin_arm64.tar.gz"
      sha256 "3133675423d5d5f4b6c4f21e91800e4d3e76112f160ff3e194652ff6015c6ed6"
    end
    on_intel do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.13.0/caplo_0.13.0_darwin_amd64.tar.gz"
      sha256 "3d762fdd831caec7ebfb6ba14071df5335ee9bad313b3fa3123a61288685fb11"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.13.0/caplo_0.13.0_linux_arm64.tar.gz"
      sha256 "8d09a6bba1e4eeef76565bf87d6c5e514993753c93447984c00cefdeb07c5d86"
    end
    on_intel do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.13.0/caplo_0.13.0_linux_amd64.tar.gz"
      sha256 "ddd868fd18e676e6034c809a58782aec4a292f30ed01a517e21dcfe901fad410"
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
