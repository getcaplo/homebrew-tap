class Caplo < Formula
  desc "Command-line interface for Caplo agents, tools, and workspaces"
  homepage "https://app.caplo.si"
  version "0.12.1"

  on_macos do
    on_arm do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.12.1/caplo_0.12.1_darwin_arm64.tar.gz"
      sha256 "bd7f848a9a12486a4ae6af645b95a9988b86e9a69dc84f055e029466fe8d68de"
    end
    on_intel do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.12.1/caplo_0.12.1_darwin_amd64.tar.gz"
      sha256 "5e7734f8e90df2d8505d4fc6e796cf0403ed3c172e053cfa2244260e93fc70bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.12.1/caplo_0.12.1_linux_arm64.tar.gz"
      sha256 "12bd0d6eb2d6a6a3c119e8ba1cbcde33b1dc9f113430b45c9f51542253eab76a"
    end
    on_intel do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.12.1/caplo_0.12.1_linux_amd64.tar.gz"
      sha256 "d5687448d2375e9ee65b5d2b2a6613892380be0ae2c8f655f877a9c5eb3b3822"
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
