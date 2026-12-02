class ContainerCompose < Formula
  desc "Start local development stacks from a Compose file on Apple container"
  homepage "https://github.com/danieldonoghue/container-compose"
  url "https://github.com/danieldonoghue/container-compose/releases/download/v0.2.1/container-compose"
  sha256 "9edc6a34520757f3fae29e41fd2d0710228579d1ffc0892884e8dd85a75ad4b8"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "container-compose"
  end

  def caveats
    <<~EOS
      To use the tool as `container compose`, register it as a plugin of the
      `container` CLI. The plugin directory belongs to root, so this needs sudo,
      and sudo can ask for your password:

        sudo #{opt_bin}/container-compose plugin install

      Do it again after each `brew upgrade danieldonoghue/tap/container-compose`.
      Without the plugin, use the command `container-compose`.
    EOS
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/container-compose version")
  end
end
