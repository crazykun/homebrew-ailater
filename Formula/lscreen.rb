class Lscreen < Formula
  desc "Cross-platform screenshot & annotation tool (LaterScreen)"
  homepage "https://github.com/crazykun/LaterScreen"
  version "0.15.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/crazykun/LaterScreen/releases/download/v0.15.6/lscreen-v0.15.6-x86_64-apple-darwin.tar.gz"
      sha256 "86e74bf833dd877903126fd7e7c1ee20e916cdf82e9d383d57225d0c4f8eb9b3"
    else
      url "https://github.com/crazykun/LaterScreen/releases/download/v0.15.6/lscreen-v0.15.6-aarch64-apple-darwin.tar.gz"
      sha256 "d9f0d93d417d909ecafd3dbb01b3f1cd8163df07e9abb6a4ed6a9ce86f809691"
    end
  end

  def install
    bin.install "lscreen"
  end

  def caveats
    <<~EOS
      Run `lscreen` to stay in tray, `lscreen gui` to take a screenshot now.
      Docs: https://github.com/crazykun/LaterScreen

      二进制未做代码签名：每次 `brew upgrade` 后 macOS 视为新应用，
      「屏幕录制 / 麦克风」授权失效会重新弹窗。处理：完全退出 lscreen →
      系统设置 ▸ 隐私与安全性 ▸ 屏幕录制 / 麦克风，删除旧条目 →
      重启 lscreen 触发一次截图重新授权 → 授权后再重启一次 lscreen 生效
      （常驻进程只在启动时读取授权）。
    EOS
  end

  livecheck do
    url "https://github.com/crazykun/LaterScreen/releases/latest"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end
end
