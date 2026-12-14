class SbxTools < Formula
  desc "Run AI coding agents in Docker Sandboxes with the config you already have"
  homepage "https://github.com/ricardodantas/sbx-tools"
  version "1.16.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ricardodantas/sbx-tools/releases/download/cli-v#{version}/sbx-tools-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "13daa9502e0d2548c15e0d324b09a392df72aec007007a7e3dcf657ed18d7a02"
    end
    on_intel do
      url "https://github.com/ricardodantas/sbx-tools/releases/download/cli-v#{version}/sbx-tools-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "f3a9e7504e3b324bdf95a2e531293e046a98663f24a69c5b6297d3ed96f117af"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ricardodantas/sbx-tools/releases/download/cli-v#{version}/sbx-tools-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2ed0267cc6797dfd8d1e4fd91d786357c9424771808a16c5a97de6df570dcff9"
    end
    on_intel do
      url "https://github.com/ricardodantas/sbx-tools/releases/download/cli-v#{version}/sbx-tools-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f70f7be1daa5ff936f1b402e3c46110754867c4eb5776cbd570adc2cdcdcb19c"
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
