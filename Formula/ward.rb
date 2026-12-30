class Ward < Formula
  desc "Quality gates for code written by coding agents"
  homepage "https://github.com/RicardoRB/ward-ai"
  version "0.14.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/RicardoRB/ward-ai/releases/download/v0.14.0/ward-macos-aarch64.tar.gz"
      sha256 "b89f68531e08d5ed730f43dc09665ca37af415b0b2c5a65df2cafcae2c1e03cc"
    end
    on_intel do
      url "https://github.com/RicardoRB/ward-ai/releases/download/v0.14.0/ward-macos-x86_64.tar.gz"
      sha256 "abdf6ebf6e028646373d23ed83eb7c2125533961edb3845f9fc189d94ce354ba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/RicardoRB/ward-ai/releases/download/v0.14.0/ward-linux-aarch64.tar.gz"
      sha256 "43719ce06781d970ac33fd1907fbfad86f3689a27cad09ae7e461359f833000c"
    end
    on_intel do
      url "https://github.com/RicardoRB/ward-ai/releases/download/v0.14.0/ward-linux-x86_64.tar.gz"
      sha256 "12c54a07ac57f054b8e41de2467d78cfa4d6b482f62adcf8c6f3f407026f936a"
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
