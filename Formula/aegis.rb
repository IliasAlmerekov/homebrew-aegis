class Aegis < Formula
  desc "Heuristic shell guardrail for AI agent command execution"
  homepage "https://github.com/IliasAlmerekov/aegis-shellguard"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.11.0/aegis-macos-aarch64", using: :nounzip
      sha256 "cbaca9f32b5ef530d1a1bff1de43146de43d1edb75ef4e4f307db146bea6e5e9"
    else
      url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.11.0/aegis-macos-x86_64", using: :nounzip
      sha256 "6fbb6d9caf5dbfc30983ceba7828beb7acbc562fe8c664d58abff5a93995598a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.11.0/aegis-linux-aarch64", using: :nounzip
      sha256 "fd52fe8e90b261b50cedaa4822faaa050f0bd0c299c095930efa60ba39579bbc"
    else
      url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.11.0/aegis-linux-x86_64", using: :nounzip
      sha256 "fd4de0040bf8a57d5962548f4baf5593db816d04f14321a3598b8b926837de6f"
    end
  end

  resource "third_party_notices" do
    url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.11.0/THIRD_PARTY_NOTICES.md"
    sha256 "2b15e572af14452a2f5ee2df6e4a80f1b5e05ac94fb6c78590099405bd8545b9"
  end

  def install
    bin.install Dir["aegis-*"].first => "aegis"

    resource("third_party_notices").stage do
      (share/"doc/aegis").install "THIRD_PARTY_NOTICES.md"
    end
  end

  def caveats
    <<~EOS
      Homebrew installs the aegis binary and its third-party notices
      (share/doc/aegis/THIRD_PARTY_NOTICES.md).

      To install supported Claude Code and Codex hooks after installation:
        aegis install-hooks --all

      To enable shell-proxy mode for tools that launch commands through $SHELL -c:
        aegis setup-shell

      To undo shell-proxy setup:
        aegis setup-shell --remove

      Native Windows shells are not supported; use Aegis from WSL2 on Windows.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aegis --version")
  end
end
