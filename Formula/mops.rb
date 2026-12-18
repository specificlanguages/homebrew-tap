class Mops < Formula
  desc "CLI for inspecting, editing, building, and testing JetBrains MPS projects"
  homepage "https://github.com/specificlanguages/mops"
  url "https://github.com/specificlanguages/mops/releases/download/v0.4.0/mops-0.4.0.zip"
  sha256 "d83e7875dd4534fe0bede7d9d109280a50fd7fc623ff6719bc8639a18324de5f"
  license "Apache-2.0"

  depends_on "openjdk"

  conflicts_with "mops-edge", because: "both install the `mops` binary"

  def install
    libexec.install Dir["*"]
    (bin/"mops").write_env_script libexec/"bin/mops", Language::Java.overridable_java_home_env
  end

  test do
    assert_match "mops #{version}", shell_output("#{bin}/mops --version")
  end
end
