class Oct < Formula
  desc "One binary that organizes your AI coding CLIs — update, quota watch, maintenance"
  homepage "https://github.com/suho-han/one-click-ai-tools"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/suho-han/one-click-ai-tools/releases/download/v0.1.13/one-click-ai-tools_darwin_arm64.tar.gz"
      sha256 "86942647a15cce5873331d263a3278b006e3076612072db89c5a12e8daea43b6"
    else
      url "https://github.com/suho-han/one-click-ai-tools/releases/download/v0.1.13/one-click-ai-tools_darwin_amd64.tar.gz"
      sha256 "3df15d940022038b073db7e690a406495e93a77fb7db3d909afdf323109fa2a7"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/suho-han/one-click-ai-tools/releases/download/v0.1.13/one-click-ai-tools_linux_arm64.tar.gz"
      sha256 "35417f6e8f79b58123ada1259dc2ae052755f664617a6c2d28cc570c99e6b686"
    else
      url "https://github.com/suho-han/one-click-ai-tools/releases/download/v0.1.13/one-click-ai-tools_linux_amd64.tar.gz"
      sha256 "70e04141e7b9be3f959763869fd96b77b17507ac68fbfb18dc3f2cebe1c7d299"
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
