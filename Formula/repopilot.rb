# Template used by the release workflow to auto-update the Homebrew tap.
# 0.30.1, b8d80d2a51f561dbe6c77b6caae34d9e023202fef0a7c1a6bba03f99c9610c1e, e71dd1b48911a4d6a4b158f30e5e3572a5eb567d1194a181936d4fc5f41ecb35, 4e4011f4d96b1cb9e2979d388f5ee232bd6f714a9bc1903d1414dbb18205c928,
# 990c71b1429423c9909bd4935fe30ab0d90a8dccb1b35b8b10e67513970b7fd4 are replaced by the update-homebrew-tap CI job.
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
  version "0.30.1"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/MykytaStel/repopilot/releases/download/v#{version}/repopilot-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "b8d80d2a51f561dbe6c77b6caae34d9e023202fef0a7c1a6bba03f99c9610c1e"
    end
    on_intel do
      url "https://github.com/MykytaStel/repopilot/releases/download/v#{version}/repopilot-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "e71dd1b48911a4d6a4b158f30e5e3572a5eb567d1194a181936d4fc5f41ecb35"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MykytaStel/repopilot/releases/download/v#{version}/repopilot-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4e4011f4d96b1cb9e2979d388f5ee232bd6f714a9bc1903d1414dbb18205c928"
    end
    on_intel do
      url "https://github.com/MykytaStel/repopilot/releases/download/v#{version}/repopilot-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "990c71b1429423c9909bd4935fe30ab0d90a8dccb1b35b8b10e67513970b7fd4"
    end
  end

  def install
    bin.install "repopilot"
  end

  test do
    system "#{bin}/repopilot", "--version"
  end
end
