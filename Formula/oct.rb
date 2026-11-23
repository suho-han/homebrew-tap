class Oct < Formula
  desc "One binary that organizes your AI coding CLIs — update, quota watch, maintenance"
  homepage "https://github.com/suho-han/one-click-ai-tools"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/suho-han/one-click-ai-tools/releases/download/v0.1.11/one-click-ai-tools_darwin_arm64.tar.gz"
      sha256 "2d738e3dd73ce62191478de8e7bec4f3ed9632c9cc44a7b6d75f290921658e91"
    else
      url "https://github.com/suho-han/one-click-ai-tools/releases/download/v0.1.11/one-click-ai-tools_darwin_amd64.tar.gz"
      sha256 "9baee2ea1ff4191b5a25bde1cab50ae0e7a61e3248af7092d3ec037fa9a1ffc5"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/suho-han/one-click-ai-tools/releases/download/v0.1.11/one-click-ai-tools_linux_arm64.tar.gz"
      sha256 "039c66846b2a374992254616718179775eaf681746f7c0c35b01704f11d6face"
    else
      url "https://github.com/suho-han/one-click-ai-tools/releases/download/v0.1.11/one-click-ai-tools_linux_amd64.tar.gz"
      sha256 "c8a6eadfa0eda18d742fe2d18deb3a95955181a8777e0b8fc32b0ad0b4a5f38e"
    end
  end

  def install
    bin.install "oct"
  end

  def caveats
    <<~EOS
      oct is also distributed via the install.sh channel, which installs to
      ~/.local/bin/oct. If both are installed, `which oct` decides which one
      runs. Keep only one if that matters to you.
    EOS
  end

  test do
    assert_match "oct version #{version}", shell_output("#{bin}/oct --version")
  end
end
