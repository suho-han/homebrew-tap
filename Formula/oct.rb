class Oct < Formula
  desc "One binary that organizes your AI coding CLIs — update, quota watch, maintenance"
  homepage "https://github.com/suho-han/one-click-ai-tools"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/suho-han/one-click-ai-tools/releases/download/v0.1.12/one-click-ai-tools_darwin_arm64.tar.gz"
      sha256 "8332a4ce30fbc5a89737f7dcab7669cbeaae8492822a6e089c8f563dc5c78cf1"
    else
      url "https://github.com/suho-han/one-click-ai-tools/releases/download/v0.1.12/one-click-ai-tools_darwin_amd64.tar.gz"
      sha256 "38aa71d84e6b8f805f60798512a48e5ffbeac3121cbf42f52f9f64bcd656f063"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/suho-han/one-click-ai-tools/releases/download/v0.1.12/one-click-ai-tools_linux_arm64.tar.gz"
      sha256 "d3c7764406693ba0e9ccd906c9d4f921a011ec911270205bc69d1f579f46d095"
    else
      url "https://github.com/suho-han/one-click-ai-tools/releases/download/v0.1.12/one-click-ai-tools_linux_amd64.tar.gz"
      sha256 "98648aee1daa72391a8cb39e0969a7f6ae290f12d851e3bda2d942d51cdf6e6e"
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
