class SbxTools < Formula
  desc "Run the omp and agy Docker Sandboxes templates with your host agent config"
  homepage "https://github.com/ricardodantas/sbx-tools"
  version "1.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ricardodantas/sbx-tools/releases/download/cli-v#{version}/sbx-tools-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "e3f61a8ded1527a7c22a9d762380e7c5d80659583f5e79a951244e1e74a2b48d"
    end
    on_intel do
      url "https://github.com/ricardodantas/sbx-tools/releases/download/cli-v#{version}/sbx-tools-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "f13566063ce6d83f3bccb7d755ec22d05d5a4626b766e8a7cefae78bd98170d9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ricardodantas/sbx-tools/releases/download/cli-v#{version}/sbx-tools-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "20b65f2ea3c1f7af45bcaab7790d2c6109ea8a1504de60a3befb4ec387c43fb1"
    end
    on_intel do
      url "https://github.com/ricardodantas/sbx-tools/releases/download/cli-v#{version}/sbx-tools-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b92e819c601a1ad3f0285d3f80be39be839be5e2cb02545ff0bfa478bfe08ad0"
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
