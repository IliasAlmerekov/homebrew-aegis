class Aegis < Formula
  desc "Heuristic shell guardrail for AI agent command execution"
  homepage "https://github.com/IliasAlmerekov/aegis-shellguard"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.12.0/aegis-macos-aarch64", using: :nounzip
      sha256 "224c0e0fc86bda38fafd920e11a99d2c0fb428608807f0a36ef6ec9807c24acc"
    else
      url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.12.0/aegis-macos-x86_64", using: :nounzip
      sha256 "5a8ba92ccf5f1b9b1deef6f981cb16c75755d031b3f7196138378a816c47a710"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.12.0/aegis-linux-aarch64", using: :nounzip
      sha256 "d674cb37ae32b8663b635874b41212796aafa59cca32c9d6ab4fa0e1753af0d8"
    else
      url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.12.0/aegis-linux-x86_64", using: :nounzip
      sha256 "7bf9a9a33fa42176ce6f3689183b40373f28acbe2701ed781ab263f0eefabae7"
    end
  end

  resource "third_party_notices" do
    url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.12.0/THIRD_PARTY_NOTICES.md"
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
