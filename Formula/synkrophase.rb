class Synkrophase < Formula
  desc "Local network media controller synchronizer"
  homepage "https://github.com/landxcape/synkrophase"
  license any_of: ["MIT", "Apache-2.0"]

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/landxcape/synkrophase/releases/download/v0.8.4/synkrophase-macos-aarch64.tar.gz"
      sha256 "3f1df405c16df239ed3bab9bca068c06c99c94e8421d2fbd581dda7ee25b06bf"
    elsif Hardware::CPU.intel?
      url "https://github.com/landxcape/synkrophase/releases/download/v0.8.4/synkrophase-macos-x86_64.tar.gz"
      sha256 "cf448a4da5c88fc44149385b444f11db9be5f3b6fe518a351dbaaea2f1545c2a"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/landxcape/synkrophase/releases/download/v0.8.4/synkrophase-linux-x86_64.tar.gz"
      sha256 "561bb2522daac1fa180728f992617bb929dcc7aa5e2218ef8f59de2aaa459978"
    end
  end

  def install
    bin.install "synkro"
  end

  test do
    assert_match "0.8.4", shell_output("#{bin}/synkro --version")
  end
end
