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
      url "https://github.com/Zydra-sh/zydra-client/releases/download/v0.2.0/zydra-client-aarch64-apple-darwin.tar.xz"
      sha256 "e7d0e113e76ba2d0a059946672a6abd67c656f987e0327cb5e0f2e194885c163"
    end
    on_intel do
      url "https://github.com/Zydra-sh/zydra-client/releases/download/v0.2.0/zydra-client-x86_64-apple-darwin.tar.xz"
      sha256 "3c5fd3d0265870c9afceaa825ffeb644c0b3d41e714114b93633f2d2560271e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Zydra-sh/zydra-client/releases/download/v0.2.0/zydra-client-aarch64-unknown-linux-musl.tar.xz"
      sha256 "8017d6576879bda3d476c82f01306244e0dfed8b76da892eae8ab3a711c97799"
    end
    on_intel do
      url "https://github.com/Zydra-sh/zydra-client/releases/download/v0.2.0/zydra-client-x86_64-unknown-linux-musl.tar.xz"
      sha256 "6f15cb152401b6d207bd44d41e46b9a680a8c3139a9e5bb82808031cca6cfae7"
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
