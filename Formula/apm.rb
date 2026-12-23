class Apm < Formula
  desc "Advanced Password Manager"
  homepage "https://github.com/aaravmaloo/apm"
  url "https://github.com/aaravmaloo/apm/archive/refs/tags/v12.0.0.tar.gz"
  sha256 "3082641d4e14ee0ac8202b0dcae984938aaee73ab37de751a92bfb97426eb485"
  license "GPL-3.0-only"
 
  depends_on "go" => :build
 
  def install
    system "go", "build", "-ldflags=-s -w", "-o", bin/"apm", "."
  end
 
  test do
    assert_predicate bin/"apm", :exist?
    assert_predicate bin/"apm", :executable?
    system bin/"apm", "--help"
  end
end
