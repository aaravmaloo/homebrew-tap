class Pm < Formula
  desc "Command-line password manager that keeps your vault in one encrypted file"
  homepage "https://apmwebsite.vercel.app"
  # Keep this line: from "linux_arm64" Homebrew would read the version as 64.
  version "12.0.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/apms-org/cli/releases/download/v12.0.0/apm-v12.0.0-darwin_arm64.tar.gz"
      sha256 "6602b2b4a54c127e45ed9b07e2e0439285247af06ba47b804b8d893805dee1bd"
    end
    on_intel do
      url "https://github.com/apms-org/cli/releases/download/v12.0.0/apm-v12.0.0-darwin_amd64.tar.gz"
      sha256 "e6b49e1ec4e5dd0be6cf1d5e28c957afeb947a3cbb8c5d2841eed5857f095416"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/apms-org/cli/releases/download/v12.0.0/apm-v12.0.0-linux_arm64.tar.gz"
      sha256 "4d58fcca23dbcc6906f51c5146d427799cac66564f0bd48564598712ccdeba43"
    end
    on_intel do
      url "https://github.com/apms-org/cli/releases/download/v12.0.0/apm-v12.0.0-linux_amd64.tar.gz"
      sha256 "1eb909cf91b668609f4cc1aae465162328d984f6727bc801a72ef145a374299a"
    end
  end

  def install
    bin.install Dir["apm-v*"].first => "pm"
  end

  def caveats
    on_linux do
      "pm copies secrets with xclip. Install it if you do not have it."
    end
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/pm --version").strip
    assert_match "Vault accessible", shell_output("#{bin}/pm info")
  end
end
