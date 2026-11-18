class Aegis < Formula
  desc "Heuristic shell guardrail for AI agent command execution"
  homepage "https://github.com/IliasAlmerekov/aegis-shellguard"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.9.0/aegis-macos-aarch64", using: :nounzip
      sha256 "61e972ceb868780b600654c07387b8f27f96f9819692b10984c4d545cd291916"
    else
      url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.9.0/aegis-macos-x86_64", using: :nounzip
      sha256 "51fde11794bf694acd37ca140b11c66a7f094876775e734ea184f482f7eceab3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.9.0/aegis-linux-aarch64", using: :nounzip
      sha256 "711fb79a3e83b89374c194774d7cf08975e711fcf69146f5163cfbd0207126a9"
    else
      url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.9.0/aegis-linux-x86_64", using: :nounzip
      sha256 "c92ea20fe8d731c616bc2237db244df1dfcdd2458e6113f74f656088ae637508"
    end
  end

  resource "third_party_notices" do
    url "https://github.com/IliasAlmerekov/aegis-shellguard/releases/download/v0.9.0/THIRD_PARTY_NOTICES.md"
    sha256 "396b704f097977bd1335ad502cc29be4f443a861e445511f275020af24299d59"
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
