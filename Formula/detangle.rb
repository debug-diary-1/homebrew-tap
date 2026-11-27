class Detangle < Formula
  desc "Fast dependency analysis and architecture rules for JavaScript and TypeScript"
  homepage "https://github.com/debug-diary-1/detangle"
  version "0.3.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/debug-diary-1/detangle/releases/download/v0.3.0/detangle-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "7cdfbc3ffce35f6177c63f98353f870375de51bb8ccdbde42c5d18e76a6fae7f"
    end
    on_intel do
      url "https://github.com/debug-diary-1/detangle/releases/download/v0.3.0/detangle-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "9522b567a3f6092aacae6525bcc9df783d4aabf3c01d75e2809ac60998e75519"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/debug-diary-1/detangle/releases/download/v0.3.0/detangle-0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cd3631addbadbe76865f96794ce0b38bd7315f7dd7b528c4ceeeeae432787817"
    end
    on_intel do
      url "https://github.com/debug-diary-1/detangle/releases/download/v0.3.0/detangle-0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f90f1667e1fa054c83cdb646b38f0edf0b1875aa7fbcc55b02d6323fe12f64ea"
    end
  end

  def install
    bin.install "detangle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/detangle --version")
  end
end
