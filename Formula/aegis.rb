class Aegis < Formula
  desc "Heuristic shell guardrail for AI agent command execution"
  homepage "https://github.com/IliasAlmerekov/aegis-shellguard"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.11.1/aegis-macos-aarch64", using: :nounzip
      sha256 "4facde797f943067c416aa52a8708b0e09c11a0656b2fae161a713b071c17de4"
    else
      url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.11.1/aegis-macos-x86_64", using: :nounzip
      sha256 "3cdc13e0d28081a8cd04cc4ff61deea0bc69471d7aaead55b84aa381a787c1a9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.11.1/aegis-linux-aarch64", using: :nounzip
      sha256 "c2eb70310865b4c4e69e733ad7bfad3853b097a28bd9817dfc60c1003123643f"
    else
      url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.11.1/aegis-linux-x86_64", using: :nounzip
      sha256 "0afdb1ea791cbaf97852bd7ed9e01d01dbe012cae872b4160876c65159b3c231"
    end
  end

  resource "third_party_notices" do
    url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.11.1/THIRD_PARTY_NOTICES.md"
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
