class Caplo < Formula
  desc "Command-line interface for Caplo agents, tools, and workspaces"
  homepage "https://app.caplo.si"
  version "0.11.0"

  on_macos do
    on_arm do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.11.0/caplo_0.11.0_darwin_arm64.tar.gz"
      sha256 "5b43e9e356a55c1783b7b30e456fca1f2eadcd1574441b1328a34051d95eb57f"
    end
    on_intel do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.11.0/caplo_0.11.0_darwin_amd64.tar.gz"
      sha256 "52041258b72d16f743fe747cb2863f0661fec9717521b86787309f247af72171"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.11.0/caplo_0.11.0_linux_arm64.tar.gz"
      sha256 "2e4352d52c7a3a1692ce08c00bbc87b974e2f84fdff4991749ecee61f500377e"
    end
    on_intel do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.11.0/caplo_0.11.0_linux_amd64.tar.gz"
      sha256 "6e02d12aea654aafb7bd39392e050b3ca51e02ddc91a645bf0d7c65b8d657dc7"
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
