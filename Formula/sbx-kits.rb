class SbxKits < Formula
  desc "Run the omp and agy Docker Sandboxes templates with your host agent config"
  homepage "https://github.com/ricardodantas/sbx"
  version "1.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ricardodantas/sbx/releases/download/cli-v#{version}/sbx-kits-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "c295c82c5107fba15a1404e45989b12f356d5ae908dde78fc9062c9c49b700f9"
    end
    on_intel do
      url "https://github.com/ricardodantas/sbx/releases/download/cli-v#{version}/sbx-kits-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "29a0c3d6748a86a848d8d8b01baebfd089e231765e0819354c1d209c8e1d2e7f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ricardodantas/sbx/releases/download/cli-v#{version}/sbx-kits-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9fa1b133d5f35ac1543886a0bff5e5521ecaf519eadf5c97e8c85bf8614f9fb4"
    end
    on_intel do
      url "https://github.com/ricardodantas/sbx/releases/download/cli-v#{version}/sbx-kits-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5793dfc9ae85159d871d1f017e7c6ff4a26cd06e61c3b7aa419f78e32743c173"
    end
  end

  def install
    bin.install "sbx-kits"
  end

  def caveats
    <<~EOS
      To make `sbx run omp` and `sbx run agy` work, add to your shell rc:
        eval "$(sbx-kits shell-init)"
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sbx-kits --version")
  end
end
