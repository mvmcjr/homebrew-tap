class FindMySession < Formula
  desc "TUI to find and resume Claude Code sessions"
  homepage "https://github.com/mvmcjr/find-my-session"
  # bump version and both sha256s with each release; v* tags publish these assets
  version "0.0.1"
  license "MIT"

  on_macos do
    url "https://github.com/mvmcjr/find-my-session/releases/download/v#{version}/fms-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "9ad50b1914fae57e3cf7359dd2f1a525fc7251491b69147e44ba27398f25ec2c"
  end

  on_linux do
    # Linux releases are x86_64 only
    url "https://github.com/mvmcjr/find-my-session/releases/download/v#{version}/fms-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "1f5a16ae55bec0684b28bf60706ee404cd6f0b4c409fec311d25c880685f6868"
  end

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    bin.install "fms"
  end

  test do
    # v0.0.1 binaries predate the --version flag, so this only passes from the next release
    system "#{bin}/fms", "--version"
  end
end
