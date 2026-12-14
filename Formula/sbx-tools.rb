class SbxTools < Formula
  desc "Run AI coding agents in Docker Sandboxes with the config you already have"
  homepage "https://github.com/ricardodantas/sbx-tools"
  version "1.8.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ricardodantas/sbx-tools/releases/download/cli-v#{version}/sbx-tools-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "17dc68eb52d206f9d07062ed19c59cced6c2b1bff989cb07093a9ad95f713bc0"
    end
    on_intel do
      url "https://github.com/ricardodantas/sbx-tools/releases/download/cli-v#{version}/sbx-tools-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "d2b009ea78a3bfa4012673eb75d19e9a8155ea14cf9602bc785a95c67d4aab48"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ricardodantas/sbx-tools/releases/download/cli-v#{version}/sbx-tools-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "44f10af7b1d90e8264b0ac7e01ca411ded2cc2c18aa393a2e1dc11a9d8cde318"
    end
    on_intel do
      url "https://github.com/ricardodantas/sbx-tools/releases/download/cli-v#{version}/sbx-tools-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "249e0f6e199bc0e33ba18240b59aac9272e9bddcd5b3d29dfc3f423d33b4075a"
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
