class SbxTools < Formula
  desc "Run AI coding agents in Docker Sandboxes with the config you already have"
  homepage "https://github.com/ricardodantas/sbx-tools"
  version "1.21.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ricardodantas/sbx-tools/releases/download/cli-v#{version}/sbx-tools-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "3f7ca50e75aa749e21a5958cacb2b87689fc7cd1ee40c8f837e67663015b4c5b"
    end
    on_intel do
      url "https://github.com/ricardodantas/sbx-tools/releases/download/cli-v#{version}/sbx-tools-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "0d19692ab712873aa9bd51d1715ee7813d0b9510d034e47fad519fab21363bef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ricardodantas/sbx-tools/releases/download/cli-v#{version}/sbx-tools-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9f8a3ab2e4ec48526385da944db3ae345f4fef91715b6d6d139bc5906d66eadd"
    end
    on_intel do
      url "https://github.com/ricardodantas/sbx-tools/releases/download/cli-v#{version}/sbx-tools-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cafcb1f732b417e3604178c2f03dc337b8dca67a3be1a07d9dd194ab281f1253"
    end
  end

  def install
    bin.install "sbx-tools"
  end

  def caveats
    <<~EOS
      Finish with one command. It adds the `sbx run omp` hook to your shell
      rc, allows the sbx-tools images in sbx and installs the agent skill
      (safe to re-run):
        sbx-tools setup
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sbx-tools --version")
  end
end
