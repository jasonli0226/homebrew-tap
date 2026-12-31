class Jas < Formula
  desc "Inline Go coding-agent harness for terminal chat and verifiable CI runs"
  homepage "https://jasonli0226.github.io/jas-agent/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jasonli0226/jas-agent/releases/download/v1.10.0/jas_1.10.0_darwin_arm64.tar.gz"
      sha256 "e76ab7bc7ffa46405f87a71e4bd0df9a60565f99088826ac752ddd0f968a93cc"
    end

    on_intel do
      url "https://github.com/jasonli0226/jas-agent/releases/download/v1.10.0/jas_1.10.0_darwin_amd64.tar.gz"
      sha256 "d76e11914521128ebbe88eba21bddf71eb3725910e9499a80c13f9a8464b8eb0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jasonli0226/jas-agent/releases/download/v1.10.0/jas_1.10.0_linux_arm64.tar.gz"
      sha256 "196ff3e8c7ea3a62a57abd4ca75b2e9297896e31d6f773ff317eadc23c61968d"
    end

    on_intel do
      url "https://github.com/jasonli0226/jas-agent/releases/download/v1.10.0/jas_1.10.0_linux_amd64.tar.gz"
      sha256 "207bf02f95223ea080d363f25bedbfe68507387558de14e6bdc2a91b75cf459b"
    end
  end

  def install
    bin.install "jas"
  end

  test do
    assert_match "jas #{version}", shell_output("#{bin}/jas --version")
  end
end
