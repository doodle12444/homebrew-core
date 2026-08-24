# typed: false
# frozen_string_literal: true

# Homebrew formula for wtfi — Wikipedia CLI tool inspired by wtf(6)
# Upstream: https://codeberg.org/doodle124444/WTFI
class Wtfi < Formula
  desc "Wikipedia CLI tool inspired by the OG wtf(6)"
  homepage "https://codeberg.org/doodle124444/WTFI"
  url "https://codeberg.org/doodle124444/WTFI/archive/v2.5.tar.gz"
  sha256 "ac7ef3223a1b609fc1ec28ab2bbaec0b57aa31ba3f77add4c9af1d3fc57b13a0"
  license "GPL-3.0-or-later"

  depends_on "python@3"

  def install
    bin.install "main.py" => "wtfi"
    chmod 0755, bin/"wtfi"
  end

  test do
    # No arguments and empty stdin → error message about a missing query.
    output = shell_output("#{bin}/wtfi < /dev/null 2>&1", 1)
    assert_match "You did not give a valid query", output
  end
end
