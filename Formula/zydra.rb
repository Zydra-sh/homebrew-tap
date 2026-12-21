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
      url "https://github.com/Zydra-sh/zydra-client/releases/download/v0.2.1/zydra-client-aarch64-apple-darwin.tar.xz"
      sha256 "2ba01180cb28e1ba4976312d9d8e32d658768ca91e8a833e2e698e791078876f"
    end
    on_intel do
      url "https://github.com/Zydra-sh/zydra-client/releases/download/v0.2.1/zydra-client-x86_64-apple-darwin.tar.xz"
      sha256 "f6aa1373b871b83f5e287589722e0524506bf478917d95219cb1037ed08c1cd1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Zydra-sh/zydra-client/releases/download/v0.2.1/zydra-client-aarch64-unknown-linux-musl.tar.xz"
      sha256 "e6ef1e8a37d18ace699eade06561460ed325dd6b1992179388f99b535706d9e3"
    end
    on_intel do
      url "https://github.com/Zydra-sh/zydra-client/releases/download/v0.2.1/zydra-client-x86_64-unknown-linux-musl.tar.xz"
      sha256 "e26af5d137ab9b963e18bd20761bf1a4a2a7147aab1c0bbeda83ea76972217e7"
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
