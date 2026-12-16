class FindMySession < Formula
  desc "TUI to find and resume Claude Code sessions"
  homepage "https://github.com/mvmcjr/find-my-session"
  # bump version and both sha256s with each release; v* tags publish these assets
  version "0.1.0"
  license "MIT"

  on_macos do
    url "https://github.com/mvmcjr/find-my-session/releases/download/v#{version}/fms-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "2dae90e7f013f371a0ece61ead4ff94511e8579a92fb550cbd50e7b2090e6f84"
  end

  on_linux do
    # Linux releases are x86_64 only
    url "https://github.com/mvmcjr/find-my-session/releases/download/v#{version}/fms-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "631d4beed49b26486c49131f1d06d7f763437cf08c9172fca209afbb7106c862"
  end

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    bin.install "fms"
  end

  test do
    system "#{bin}/fms", "--version"
  end
end
