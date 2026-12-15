# SPDX-License-Identifier: AGPL-3.0-only
# packaging/render.sh fills the @...@ fields. The rendered file is
# Formula/zydra.rb in the tap repository Zydra-sh/homebrew-tap:
#   brew install zydra-sh/tap/zydra
# It installs the release archives (the signed binary on macOS once the
# Apple secrets are set), so the tap needs no bottles.
class Zydra < Formula
  desc "Multiplexer locally. Desktop at ssh zydra.sh"
  homepage "https://zydra.sh"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Zydra-sh/zydra-client/releases/download/v0.1.0/zydra-client-aarch64-apple-darwin.tar.xz"
      sha256 "f7cf4421af8f746b773fab8322cf912fa9f62b83eba2f7bff746cb5bac7995c1"
    end
    on_intel do
      url "https://github.com/Zydra-sh/zydra-client/releases/download/v0.1.0/zydra-client-x86_64-apple-darwin.tar.xz"
      sha256 "8b45f358709a4004a93f6c167409d53e35828217c1a5bd39a02b46d145891336"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Zydra-sh/zydra-client/releases/download/v0.1.0/zydra-client-aarch64-unknown-linux-musl.tar.xz"
      sha256 "0f5f3983a56bbac9125a9e96eca35c5af12b8bc357e6e8f66815057c70c39bad"
    end
    on_intel do
      url "https://github.com/Zydra-sh/zydra-client/releases/download/v0.1.0/zydra-client-x86_64-unknown-linux-musl.tar.xz"
      sha256 "7a7a3e71b8207d50f7f79f4934e0010e294c407fcbceb4b422633ade20e107c1"
    end
  end

  def install
    bin.install "zydra"
    # Homebrew copies LICENSE and README.md into the keg itself.
    doc.install "THIRD_PARTY.txt"
  end

  test do
    # "zydra VERSION", with " (local desktop preview)" while it is one.
    assert_match "zydra #{version}", shell_output("#{bin}/zydra --version")
  end
end
