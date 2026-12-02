class ContainerCompose < Formula
  desc "Start local development stacks from a Compose file on Apple container"
  homepage "https://github.com/danieldonoghue/container-compose"
  url "https://github.com/danieldonoghue/container-compose/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "93e156c905ac0352289ee4c465237f7c5349c4959157bc8c85416f951697f931"
  license "MIT"
  head "https://github.com/danieldonoghue/container-compose.git", branch: "master"

  depends_on "go" => :build
  depends_on arch: :arm64
  depends_on :macos

  # The commit of the tag, for `container-compose version`. The source archive has no git data.
  TAG_COMMIT = "a1ec414".freeze

  def install
    ENV["CGO_ENABLED"] = "0"
    commit = build.head? ? Utils.git_short_head : TAG_COMMIT
    ldflags = %W[
      -s -w
      -X github.com/danieldonoghue/container-compose/internal/version.Version=v#{version}
      -X github.com/danieldonoghue/container-compose/internal/version.Commit=#{commit}
    ]
    system "go", "build", *std_go_args(ldflags:), "./cmd/container-compose"
    pkgshare.install "plugin/config.toml"
  end

  def caveats
    <<~EOS
      To use the tool as `container compose`, register it as a plugin of the
      `container` CLI. The plugin directory belongs to root, so this needs sudo:

        sudo install -d -o root -g wheel -m 0755 /usr/local/libexec/container-plugins/compose/bin
        sudo install -o root -g wheel -m 0644 #{opt_pkgshare}/config.toml /usr/local/libexec/container-plugins/compose/config.toml
        sudo install -o root -g wheel -m 0755 #{opt_bin}/container-compose /usr/local/libexec/container-plugins/compose/bin/compose

      Do the last command again after each `brew upgrade container-compose`.
      Without the plugin, use the command `container-compose`.
    EOS
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/container-compose version")
  end
end
