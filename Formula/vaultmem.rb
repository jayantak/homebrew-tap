class Vaultmem < Formula
  desc "Agent memory over an Obsidian vault: bash + ripgrep, no database"
  homepage "https://github.com/jayantak/vaultmem"
  url "https://github.com/jayantak/vaultmem/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "0d74ba7a50c0b910617a4505ba6cd7368b69b87eb73f4c3a34aa73011df2e3f5"
  license "MIT"

  depends_on "ripgrep"

  def install
    bin.install "vaultmem"
    pkgshare.install "skills"
    pkgshare.install ".claude-plugin"
    doc.install "README.md", "SCHEMA.md"
    doc.install Dir["docs/*"]
  end

  test do
    assert_match "vaultmem", shell_output("#{bin}/vaultmem --help")
    (testpath/"config.toml").write <<~TOML
      [defaults]
      vault = "demo"

      [vault.demo]
      label = "Demo"
      path = "#{testpath}/vault"
    TOML
    ENV["VAULTMEM_CONFIG"] = testpath/"config.toml"
    assert_match "demo", shell_output("#{bin}/vaultmem vaults")
  end
end
