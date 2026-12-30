# Written by chrom-ar/packages (scripts/sign-release.sh). DO NOT EDIT.
cask "chroma" do
  version "0.8.30"

  on_macos do
    on_arm do
      sha256 "ce5e27d3b4bcec223f9ba8cc8ed8ab36d3b1c78497ffcc089b138704a214c3c7"
      url "https://github.com/chrom-ar/chroma-cli/releases/download/v#{version}/chroma_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "fa6e98954dd2f58e6dfb58d34ea63e5c6de433afba5efbcec9be5d0ac7cece9a"
      url "https://github.com/chrom-ar/chroma-cli/releases/download/v#{version}/chroma_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "06d484fb34797a15ae9bfd6834f27ad59416b5d2584867fd8885f2eb64dd839e"
      url "https://github.com/chrom-ar/chroma-cli/releases/download/v#{version}/chroma_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "cab524e9349c741a3058cc6dd25056a938bb3b6518bc2f9d37cfea645821125f"
      url "https://github.com/chrom-ar/chroma-cli/releases/download/v#{version}/chroma_linux_amd64.tar.gz"
    end
  end

  name "chroma"
  desc "Chroma from the terminal: Collector's issues, logs and source maps, HKr's findings and scans, and Abu's requests"
  homepage "https://github.com/chrom-ar/chroma-cli"

  livecheck do
    skip "Auto-generated on release."
  end

  binary "chroma"

  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/chroma"]
    end
  end

  zap :not_required
end
