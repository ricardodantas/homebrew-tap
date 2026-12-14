class SbxTools < Formula
  desc "Run AI coding agents in Docker Sandboxes with the config you already have"
  homepage "https://github.com/ricardodantas/sbx-tools"
  version "1.5.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ricardodantas/sbx-tools/releases/download/cli-v#{version}/sbx-tools-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "576650be8a5bc87fa88bfc752ddf120313c8b0abb134e07331b3e573c6fac9b8"
    end
    on_intel do
      url "https://github.com/ricardodantas/sbx-tools/releases/download/cli-v#{version}/sbx-tools-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "31b463016e69db87d619465fd5c2519d9645b07234d1eac154c0cb9fc6ac2815"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ricardodantas/sbx-tools/releases/download/cli-v#{version}/sbx-tools-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1c447d7570ed2bf77e376d9ebb10bf45260a35b4ea260775283d4466e6a6acf9"
    end
    on_intel do
      url "https://github.com/ricardodantas/sbx-tools/releases/download/cli-v#{version}/sbx-tools-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b5d3da3e2c8ad9fc5556e974caaaa098c80778bdefa2c0dd81307ca177c3ecd3"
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
