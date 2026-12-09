class Synkrophase < Formula
  desc "Local network media controller synchronizer"
  homepage "https://github.com/landxcape/synkrophase"
  license any_of: ["MIT", "Apache-2.0"]

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/landxcape/synkrophase/releases/download/v0.9.0/synkrophase-macos-aarch64.tar.gz"
      sha256 "828eb89d02c54da59e8379d52d0f9cad7606156e8ebc6dd29ce1f884948ddef2"
    elsif Hardware::CPU.intel?
      url "https://github.com/landxcape/synkrophase/releases/download/v0.9.0/synkrophase-macos-x86_64.tar.gz"
      sha256 "bf237e79156e692fe0863c517e36d92787ece09615bae81290358268fa5be9c1"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/landxcape/synkrophase/releases/download/v0.9.0/synkrophase-linux-x86_64.tar.gz"
      sha256 "d353464cf3282e57e07bd3e8f0734b61a7fbac730d02a95191a3323bc6a99a96"
    end
  end

  def install
    bin.install "synkro"
  end

  test do
    assert_match "0.9.0", shell_output("#{bin}/synkro --version")
  end
end
