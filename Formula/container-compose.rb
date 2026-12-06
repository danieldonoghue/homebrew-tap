class ContainerCompose < Formula
  desc "Start local development stacks from a Compose file on Apple container"
  homepage "https://github.com/danieldonoghue/container-compose"
  url "https://github.com/danieldonoghue/container-compose/releases/download/v0.2.2/container-compose-signed"
  sha256 "53234953d3a7037612596eadbda7e7346805bb24c0e0fd7eea9ba0303bbeb868"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    # The release file signed with the Developer ID and notarized; the command keeps its usual name.
    bin.install "container-compose-signed" => "container-compose"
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
