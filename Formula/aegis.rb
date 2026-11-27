class Aegis < Formula
  desc "Heuristic shell guardrail for AI agent command execution"
  homepage "https://github.com/IliasAlmerekov/aegis-shellguard"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.10.1/aegis-macos-aarch64", using: :nounzip
      sha256 "cf44002a9d521af0f71b460f26da639f7a23d1a4dce643a119cb5a4a64309cb5"
    else
      url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.10.1/aegis-macos-x86_64", using: :nounzip
      sha256 "2021be3bc2aaecd50ce7c3e837c696479e367f2b140f760aa0a1dd94b79d33ef"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.10.1/aegis-linux-aarch64", using: :nounzip
      sha256 "8c9e84fd2e8d15e78394726ecd9aa40f6b4472c795239549e3de92e200da3033"
    else
      url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.10.1/aegis-linux-x86_64", using: :nounzip
      sha256 "4880e436dbefa60597d9da30fde0b43fe3dc7634e88d0e5b6dc129871a683fdf"
    end
  end

  resource "third_party_notices" do
    url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.10.1/THIRD_PARTY_NOTICES.md"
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
