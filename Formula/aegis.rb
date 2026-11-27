class Aegis < Formula
  desc "Heuristic shell guardrail for AI agent command execution"
  homepage "https://github.com/IliasAlmerekov/aegis-shellguard"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.10.0/aegis-macos-aarch64", using: :nounzip
      sha256 "5807ea6e5e4682af9f2b2bcaca40345ad855f74392fc035b1d6373266879243b"
    else
      url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.10.0/aegis-macos-x86_64", using: :nounzip
      sha256 "7f75eead7c27e72c69c371310f47f8f3d0aad1c347106023960a0b933bff42d8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.10.0/aegis-linux-aarch64", using: :nounzip
      sha256 "bc687ca2641c6520bda693a1e6cc4394f85b38b6831fa55f02534a1aae71f143"
    else
      url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.10.0/aegis-linux-x86_64", using: :nounzip
      sha256 "5182b40e176ef12d871fa87fcb75e4a40ca6417cc992d46e20fef7b1afa7933f"
    end
  end

  resource "third_party_notices" do
    url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.10.0/THIRD_PARTY_NOTICES.md"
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
    assert_match "brew-test", shell_output("#{bin}/aegis -c 'echo brew-test'")
  end
end
