class MopsEdge < Formula
  desc "CLI for inspecting, editing, building, and testing JetBrains MPS projects"
  homepage "https://github.com/specificlanguages/mops"
  url "https://github.com/specificlanguages/mops/releases/download/edge/mops-edge-0.4.0-edge.202612171659.zip"
  version "0.4.0-edge.202612171659"
  sha256 "680054d48b7984224eb96a024d087ff69a26a190b156f8fe9227f2eee9c89e03"
  license "Apache-2.0"

  depends_on "openjdk"

  conflicts_with "mops", because: "both install the `mops` binary"

  def install
    libexec.install Dir["*"]
    (bin/"mops").write_env_script libexec/"bin/mops", Language::Java.overridable_java_home_env
  end

  test do
    assert_match "mops #{version}", shell_output("#{bin}/mops --version")
  end
end
