class Synkrophase < Formula
  desc "Local network media controller synchronizer"
  homepage "https://github.com/landxcape/synkrophase"
  license any_of: ["MIT", "Apache-2.0"]

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/landxcape/synkrophase/releases/download/v0.8.5/synkrophase-macos-aarch64.tar.gz"
      sha256 "ebdf5d16c0c0c79e317fc9f51057d03a2b3dd3ab43446c894cd6d2d6e907d1a7"
    elsif Hardware::CPU.intel?
      url "https://github.com/landxcape/synkrophase/releases/download/v0.8.5/synkrophase-macos-x86_64.tar.gz"
      sha256 "83d7d8c119a7a25111b86d05ce6df77194fc4535e641b03ed59ae200d5014fc4"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/landxcape/synkrophase/releases/download/v0.8.5/synkrophase-linux-x86_64.tar.gz"
      sha256 "ea97af3bb9fede01d2c705016d59f0d6ae90b577ae976be80d0353a316cdd776"
    end
  end

  def install
    bin.install "synkro"
  end

  test do
    assert_match "0.8.5", shell_output("#{bin}/synkro --version")
  end
end
