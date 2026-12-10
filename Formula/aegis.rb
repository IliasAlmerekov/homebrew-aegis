class Aegis < Formula
  desc "Heuristic shell guardrail for AI agent command execution"
  homepage "https://github.com/IliasAlmerekov/aegis-shellguard"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.11.2/aegis-macos-aarch64", using: :nounzip
      sha256 "8976e65980ef8a17288a4090ec66c36ef3dc75aa159c59df355ba69ef68caf46"
    else
      url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.11.2/aegis-macos-x86_64", using: :nounzip
      sha256 "4e8bd7ac1899754076f7e5e5401aa1a3abc2839a9bcc11c2342782d4d7706f69"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.11.2/aegis-linux-aarch64", using: :nounzip
      sha256 "02c27adb962f4338837748f49342079782295d8c967d1c894c002bb821631460"
    else
      url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.11.2/aegis-linux-x86_64", using: :nounzip
      sha256 "2572289d8f3c3dc601422077a23de88e8a5456b52395e04219cbc42fae7ef6de"
    end
  end

  resource "third_party_notices" do
    url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.11.2/THIRD_PARTY_NOTICES.md"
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
