# Template used by the release workflow to auto-update the Homebrew tap.
# 0.30.0, 5079c32fb95095862dd4ed1263f632e5d6dffd0054e134dbf1262b68d87d5dc1, c19310054e3da4e0cc1af5bea13cb37a87b59e3b11fa0d2921d8f718a78f4d63, 81028aa6e622fd01242a07664408afc8fabfdbbcecf945090a51682b8ac60981,
# fb44925f7039443fbd5ba5fe8082daf9796e2ecc0b3151df0d2eadfdd2c9199f are replaced by the update-homebrew-tap CI job.
#
# Manual setup (one-time):
#   1. Create repo MykytaStel/homebrew-repopilot with a Formula/ directory.
#   2. Add HOMEBREW_TAP_TOKEN (PAT with repo write scope) to the main repo secrets.
#   After that, every v* tag triggers an automatic formula update.
#
# Manual install:
#   brew tap mykytastel/repopilot
#   brew install repopilot

class Repopilot < Formula
  desc "Local-first CLI for reviewing Git changes before merge"
  homepage "https://github.com/MykytaStel/repopilot"
  version "0.30.0"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/MykytaStel/repopilot/releases/download/v#{version}/repopilot-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "5079c32fb95095862dd4ed1263f632e5d6dffd0054e134dbf1262b68d87d5dc1"
    end
    on_intel do
      url "https://github.com/MykytaStel/repopilot/releases/download/v#{version}/repopilot-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "c19310054e3da4e0cc1af5bea13cb37a87b59e3b11fa0d2921d8f718a78f4d63"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MykytaStel/repopilot/releases/download/v#{version}/repopilot-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "81028aa6e622fd01242a07664408afc8fabfdbbcecf945090a51682b8ac60981"
    end
    on_intel do
      url "https://github.com/MykytaStel/repopilot/releases/download/v#{version}/repopilot-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fb44925f7039443fbd5ba5fe8082daf9796e2ecc0b3151df0d2eadfdd2c9199f"
    end
  end

  def install
    bin.install "repopilot"
  end

  test do
    system "#{bin}/repopilot", "--version"
  end
end
