class Ward < Formula
  desc "Quality gates for code written by coding agents"
  homepage "https://github.com/RicardoRB/ward-ai"
  version "0.14.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/RicardoRB/ward-ai/releases/download/v0.14.1/ward-macos-aarch64.tar.gz"
      sha256 "1022349e366c05a57f0fcd233e57525a1ee6aae1f78c09dcc0293fad978ed1ee"
    end
    on_intel do
      url "https://github.com/RicardoRB/ward-ai/releases/download/v0.14.1/ward-macos-x86_64.tar.gz"
      sha256 "1d606a894b33c9847cd4d73fc6613a7177d09423edd48f9b449bebfe3a347af4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/RicardoRB/ward-ai/releases/download/v0.14.1/ward-linux-aarch64.tar.gz"
      sha256 "41b33c339e7149e33c009361cfaad55df8466ad6dba3dcd709b2916f4e93bdfa"
    end
    on_intel do
      url "https://github.com/RicardoRB/ward-ai/releases/download/v0.14.1/ward-linux-x86_64.tar.gz"
      sha256 "3cfcfefb48f5bf3f7758251343e034941c8af177aaf81e59b7ff2b3ae41b1a31"
    end
  end

  def install
    bin.install "ward"
    prefix.install "LICENSE", "NOTICE", "THIRD-PARTY-LICENSES"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ward --version")
  end
end
