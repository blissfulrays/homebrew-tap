class Pushq < Formula
  desc "Self-hosted HTTP push task queue (open-source Cloud Tasks alternative)"
  homepage "https://pushqueue.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/blissfulrays/pushq/releases/download/v1.2.0/pushq_1.2.0_darwin_arm64.tar.gz"
      sha256 "7b2eb6cea2d60c923908679e0586cb19efcc48e098da0367e4a1224483a99a3d"
    end
    on_intel do
      url "https://github.com/blissfulrays/pushq/releases/download/v1.2.0/pushq_1.2.0_darwin_amd64.tar.gz"
      sha256 "e84e747c9dbf3d24c235bf0bef51eea7ab63c8591f56efdc203c26bf1214d1d9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blissfulrays/pushq/releases/download/v1.2.0/pushq_1.2.0_linux_arm64.tar.gz"
      sha256 "480a063cb9a1605784b77a90a087c589435428bc0f1724c23e57e00cff08d4da"
    end
    on_intel do
      url "https://github.com/blissfulrays/pushq/releases/download/v1.2.0/pushq_1.2.0_linux_amd64.tar.gz"
      sha256 "510fb647395e5d1626e7a2496e5924361a23fff4218e31fc02d666a8855cb638"
    end
  end

  def install
    bin.install "pushq"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pushq version")
  end
end
