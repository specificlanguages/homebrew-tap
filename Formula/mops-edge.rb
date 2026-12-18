class MopsEdge < Formula
  desc "CLI for inspecting, editing, building, and testing JetBrains MPS projects"
  homepage "https://github.com/specificlanguages/mops"
  url "https://github.com/specificlanguages/mops/releases/download/edge/mops-edge-0.4.0-edge.202612181422.zip"
  version "0.4.0-edge.202612181422"
  sha256 "7a06c66abee01f48aced78f09c8531f92ae085ab55d535f23a8726c80763dff7"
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
