class CorntchapCli < Formula
  desc "Command-line board and relay for the corntchap agent coordination server"
  homepage "https://github.com/cratestack/corntchap"
  license "MIT"

  # The version is read from the URLs (an explicit `version` would be redundant: brew audit rejects it).
  # scripts/render-formula.sh rewrites this file from scripts/formula.rb.tpl; do not edit it by hand.
  on_macos do
    on_arm do
      url "https://github.com/cratestack/corntchap/releases/download/v0.3.0/corntchap-cli-darwin-arm64.tar.gz"
      sha256 "855b40adf7bf0deb9ee8e55b9cd1170d97b237004c7d35162c2912d8e24749f9"
    end
    on_intel do
      url "https://github.com/cratestack/corntchap/releases/download/v0.3.0/corntchap-cli-darwin-x86_64.tar.gz"
      sha256 "7019ce858f125e130c62723c4101a63274aa3ff3e909b16f941cfd7714cfb850"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cratestack/corntchap/releases/download/v0.3.0/corntchap-cli-linux-aarch64.tar.gz"
      sha256 "d83e175aebd91ce5da68ce0b7406aadbe50cd8a1a424aeec609c766cc07ebd75"
    end
    on_intel do
      url "https://github.com/cratestack/corntchap/releases/download/v0.3.0/corntchap-cli-linux-x86_64.tar.gz"
      sha256 "bc81d13d112b853cc463c4c99c61040b162149ffceffab0b1c691aa309ad0acd"
    end
  end

  def install
    # the tarball holds one file, corntchap-cli-<platform>
    bin.install Dir["corntchap-cli-*"].first => "corntchap-cli"
    # bash, zsh and fish completions from `corntchap-cli completions <shell>` (corntchap >= 0.2.0)
    generate_completions_from_executable(bin/"corntchap-cli", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corntchap-cli --version")
    assert_match "#compdef corntchap-cli", shell_output("#{bin}/corntchap-cli completions zsh")
  end
end
