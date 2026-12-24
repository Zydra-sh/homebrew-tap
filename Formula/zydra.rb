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
      url "https://github.com/Zydra-sh/zydra-client/releases/download/v0.3.0/zydra-client-aarch64-apple-darwin.tar.xz"
      sha256 "c07f107bcb04f5f12d56f2b0fccd3208d11d77bd4ff6c5666d7afbbe8c2cbf23"
    end
    on_intel do
      url "https://github.com/Zydra-sh/zydra-client/releases/download/v0.3.0/zydra-client-x86_64-apple-darwin.tar.xz"
      sha256 "8fdc02e5b81945b60019b13291b15e1014cfa00adc6eca08674e005e2df04c5e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Zydra-sh/zydra-client/releases/download/v0.3.0/zydra-client-aarch64-unknown-linux-musl.tar.xz"
      sha256 "182a58c45c8c00168913db4133ed8ff5ae9276e1ce6cb18f8120b55066997305"
    end
    on_intel do
      url "https://github.com/Zydra-sh/zydra-client/releases/download/v0.3.0/zydra-client-x86_64-unknown-linux-musl.tar.xz"
      sha256 "4b0160e26602b15913f9849b524d4c799fd626ada0f2c6050319eeec5ea68230"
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
