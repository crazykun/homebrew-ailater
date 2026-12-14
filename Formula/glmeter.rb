class Glmeter < Formula
  desc "GLM Coding Plan quota tray monitor: 5h window, reset countdown, one-click activation"
  homepage "https://github.com/crazykun/GLMeter"
  version "0.2.18"
  license "MIT"

  livecheck do
    url "https://github.com/crazykun/GLMeter/releases/latest"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/crazykun/GLMeter/releases/download/v0.2.18/glmeter-macos-x86_64.tar.gz"
      sha256 "e2d5f28273afac8a4e281f0da9ac116ddb56cf2f2ba7f0663b784549d4e8fecb"
    else
      url "https://github.com/crazykun/GLMeter/releases/download/v0.2.18/glmeter-macos-aarch64.tar.gz"
      sha256 "8c637bbe66d6783f7907aa5eba78ee40737cc6429aa4930170722f70d60be3c5"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/crazykun/GLMeter/releases/download/v0.2.18/glmeter-linux-x86_64.tar.gz"
      sha256 "a50452fafee4f23f21983644126eda85a5d8aef7312ad1a0f6d5b9a9d70845e7"
    else
      depends_on arch: :x86_64
    end
  end

  def install
    bin.install "glmeter"
  end

  def caveats
    <<~EOS
      First run creates a config template at:
        ~/.config/glmeter/config.toml (Linux/macOS)
        %APPDATA%\\glmeter\\config.toml (Windows)
      Fill in api_key from https://open.bigmodel.cn (CN) or https://z.ai (global),
      then click "↻ 立即刷新" in the tray menu.

      Tray:  glmeter          (5h quota, reset countdown, auto-activate)
      CLI:   glmeter --check  (print quota & exit)
             glmeter --check --activate
      Docs:  https://github.com/crazykun/GLMeter
    EOS
  end
end
