class Caplo < Formula
  desc "Command-line interface for Caplo agents, tools, and workspaces"
  homepage "https://app.caplo.si"
  version "0.15.0"

  on_macos do
    on_arm do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.15.0/caplo_0.15.0_darwin_arm64.tar.gz"
      sha256 "cfe0166ad3deddf45426bfa48273dc033d41ff8f602c6dd4b1352b0e6da90fb6"
    end
    on_intel do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.15.0/caplo_0.15.0_darwin_amd64.tar.gz"
      sha256 "414a3dde40bd61ff9722486d9d5fbedb6120b540d51699ef3a456bea81a0a309"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.15.0/caplo_0.15.0_linux_arm64.tar.gz"
      sha256 "4af3c4ecb95496e559a5cdc2ab4b38f97a93f8a169962aa8ebb9f4da16c4a83c"
    end
    on_intel do
      url "https://github.com/getcaplo/homebrew-tap/releases/download/v0.15.0/caplo_0.15.0_linux_amd64.tar.gz"
      sha256 "f3fc139be62e06856215a759c7d5ce5e11abfa510d807d13e4988e9e13e23054"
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
