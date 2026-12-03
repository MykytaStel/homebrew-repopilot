# Template used by the release workflow to auto-update the Homebrew tap.
# 0.29.0, d381e4d0de3d2b061507cb01bd21b1638d1363ba1a1ed88811fbeb026177405e, 31317a01b9116b8157c3bf07e0c80e6a7ea50c4daf09d48e7b27ea73c0fa932a, 3f43fdf8d6b88c76152c95908589ae15b39f53c61eab57a74a6e4a7cb3a04764,
# aba63de3375169989d26ab6368ba0be5be2c8a193a3b75971754e9e6940f9f11 are replaced by the update-homebrew-tap CI job.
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
  version "0.29.0"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/MykytaStel/repopilot/releases/download/v#{version}/repopilot-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "d381e4d0de3d2b061507cb01bd21b1638d1363ba1a1ed88811fbeb026177405e"
    end
    on_intel do
      url "https://github.com/MykytaStel/repopilot/releases/download/v#{version}/repopilot-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "31317a01b9116b8157c3bf07e0c80e6a7ea50c4daf09d48e7b27ea73c0fa932a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MykytaStel/repopilot/releases/download/v#{version}/repopilot-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3f43fdf8d6b88c76152c95908589ae15b39f53c61eab57a74a6e4a7cb3a04764"
    end
    on_intel do
      url "https://github.com/MykytaStel/repopilot/releases/download/v#{version}/repopilot-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aba63de3375169989d26ab6368ba0be5be2c8a193a3b75971754e9e6940f9f11"
    end
  end

  def install
    bin.install "repopilot"
  end

  test do
    system "#{bin}/repopilot", "--version"
  end
end
