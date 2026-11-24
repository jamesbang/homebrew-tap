class Nirenne < Formula
  desc "Manage multiple AI coding agents in one tmux screen"
  homepage "https://github.com/jamesbang/nirenne"
  url "https://github.com/jamesbang/nirenne/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "bcfccc6655a1613e777ca3631253a72c88b98de305d93945bdd1b548bdb2892f"
  license "MIT"

  depends_on "tmux"
  uses_from_macos "python"

  def install
    libexec.install Dir["*"]
    (bin/"nirenne-setup").write <<~EOS
      #!/bin/bash
      exec "#{opt_libexec}/install.sh" "$@"
    EOS
    (bin/"nirenne-uninstall").write <<~EOS
      #!/bin/bash
      exec "#{opt_libexec}/uninstall.sh" "$@"
    EOS
  end

  def caveats
    <<~EOS
      To finish setup, run (also after every `brew upgrade nirenne`):
        nirenne-setup
      Then open a new terminal tab and run:
        nirenne

      Before `brew uninstall nirenne`, run nirenne-uninstall to remove
      the settings and hooks it added.
    EOS
  end

  test do
    assert_equal version.to_s, (libexec/"VERSION").read.strip
    assert_path_exists libexec/"install.sh"
  end
end
