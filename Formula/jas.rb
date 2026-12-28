class Jas < Formula
  desc "Inline Go coding-agent harness for terminal chat and verifiable CI runs"
  homepage "https://jasonli0226.github.io/jas-agent/"
  version "1.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jasonli0226/jas-agent/releases/download/v#{version}/jas_#{version}_darwin_arm64.tar.gz"
      sha256 "a9b5ed5d18bde5d1e23c335185ab9877d7304f984ac52537e26eaddf97049a11"
    end

    on_intel do
      url "https://github.com/jasonli0226/jas-agent/releases/download/v#{version}/jas_#{version}_darwin_amd64.tar.gz"
      sha256 "bdd172d087f862a88889b5c494b322f49a912b7051f12533e59eff4df2e70315"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jasonli0226/jas-agent/releases/download/v#{version}/jas_#{version}_linux_arm64.tar.gz"
      sha256 "819f9df5817de30ff5e73126475ec04f6f0b39baefba0b279bb373a88870f85a"
    end

    on_intel do
      url "https://github.com/jasonli0226/jas-agent/releases/download/v#{version}/jas_#{version}_linux_amd64.tar.gz"
      sha256 "4132d670e5eaffffe9a276dd6536f3c052069c01f14da93c086508a446a36f74"
    end
  end

  def install
    bin.install "jas"
  end

  test do
    assert_match "jas #{version}", shell_output("#{bin}/jas --version")
  end
end
