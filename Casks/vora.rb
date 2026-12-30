# Written by chrom-ar/packages (scripts/sign-release.sh). DO NOT EDIT.
cask "vora" do
  version "0.8.0"

  on_macos do
    on_arm do
      sha256 "1e51378f39a8d1fd4f7100759b71865033a0bfd3c8444c8fa998ac3921d30fba"
      url "https://github.com/chrom-ar/vora-cli/releases/download/v#{version}/vora_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "2309ce880211901a23adf8c44347c1e22e7fe7b1896693552e7044dcf31b98a8"
      url "https://github.com/chrom-ar/vora-cli/releases/download/v#{version}/vora_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "cf53ada18b980675672f5c9dcf88dd9a582260b4fb6f75447b63d1a10428aabb"
      url "https://github.com/chrom-ar/vora-cli/releases/download/v#{version}/vora_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "461b2f13f9a74b8a9a17bfad8fc1b4363eea11179b0b118c900179cdf0220eea"
      url "https://github.com/chrom-ar/vora-cli/releases/download/v#{version}/vora_linux_amd64.tar.gz"
    end
  end

  name "vora"
  desc "Use Vora from the terminal: scans and findings"
  homepage "https://github.com/chrom-ar/vora-cli"

  livecheck do
    skip "Auto-generated on release."
  end

  binary "vora"

  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/vora"]
    end
  end

  zap :not_required
end
