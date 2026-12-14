class SbxTools < Formula
  desc "Run AI coding agents in Docker Sandboxes with the config you already have"
  homepage "https://github.com/ricardodantas/sbx-tools"
  version "1.17.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ricardodantas/sbx-tools/releases/download/cli-v#{version}/sbx-tools-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "db12332d3a8865be6b14199d3ce5e2236641f84282f917b57361bd34c1233ff1"
    end
    on_intel do
      url "https://github.com/ricardodantas/sbx-tools/releases/download/cli-v#{version}/sbx-tools-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "9f084fed44df95df293c118837c3d713198ce804806992d819cfd3da8e29b404"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ricardodantas/sbx-tools/releases/download/cli-v#{version}/sbx-tools-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "559be35690d69d03d1d55e2339eea41cea5eacb6ca6282bdba3cb49399986768"
    end
    on_intel do
      url "https://github.com/ricardodantas/sbx-tools/releases/download/cli-v#{version}/sbx-tools-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3f1931e55bd6611db009ef0992cd26f36e7dfb70295f062f4b97144860f969ba"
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
