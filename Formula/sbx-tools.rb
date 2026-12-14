class SbxTools < Formula
  desc "Run the omp and agy Docker Sandboxes templates with your host agent config"
  homepage "https://github.com/ricardodantas/sbx-tools"
  version "1.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ricardodantas/sbx-tools/releases/download/cli-v#{version}/sbx-tools-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "1715f515698e9cdcb73660785d2f302ccb27d295ea0db2a485c9fc846cfa5c6a"
    end
    on_intel do
      url "https://github.com/ricardodantas/sbx-tools/releases/download/cli-v#{version}/sbx-tools-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "a77908bf13aeb8e817d04bbb5e62408fff9fc593570b5570cc30e6adaff48497"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ricardodantas/sbx-tools/releases/download/cli-v#{version}/sbx-tools-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6a6664fc4bde4b6cee778b7ef3c810990a1e23939637d8fe3bc369bde133d5bc"
    end
    on_intel do
      url "https://github.com/ricardodantas/sbx-tools/releases/download/cli-v#{version}/sbx-tools-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d7d3a0b47945b8fbb88eb410f2fdf9276a4b216f59e88af60723b0aab2bf1ca2"
    end
  end

  def install
    bin.install "sbx-tools"
  end

  def caveats
    <<~EOS
      To make `sbx run omp` and `sbx run agy` work, add to your shell rc:
        eval "$(sbx-tools shell-init)"
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sbx-tools --version")
  end
end
