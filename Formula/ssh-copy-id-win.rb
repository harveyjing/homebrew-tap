class SshCopyIdWin < Formula
  desc "Install SSH keys on Windows OpenSSH servers, like ssh-copy-id"
  homepage "https://github.com/harveyjing/ssh-copy-id-win"
  url "https://github.com/harveyjing/ssh-copy-id-win/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "20bf2807d4f25cff68315d2e23499f9dcefc1a30a201b0d0d446a2362fb8edd7"
  license "MIT"

  bottle do
    root_url "https://github.com/harveyjing/homebrew-tap/releases/download/ssh-copy-id-win-0.1.1"
    sha256 cellar: :any_skip_relocation, all: "7f568186cb4ac61d6addcbb546524c4653d41ce951e0ca558f381cb2e3739b6c"
  end

  def install
    bin.install "ssh-copy-id-win"
  end

  test do
    assert_match "ssh-copy-id-win #{version}", shell_output("#{bin}/ssh-copy-id-win -V")
    # A file with no public key in it must be refused before any connection.
    (testpath/"empty.pub").write "not a key\n"
    output = shell_output("#{bin}/ssh-copy-id-win -i #{testpath}/empty.pub user@host 2>&1", 1)
    assert_match "no public key found", output
  end
end
