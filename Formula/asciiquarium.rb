class Asciiquarium < Formula
  desc "Enjoy the mysteries of the sea from the safety of your own terminal"
  homepage "https://github.com/aaron-nall/asciiquarium"
  url "https://github.com/aaron-nall/asciiquarium/archive/refs/tags/v1.2.tar.gz"
  # Update sha256 after creating the v1.2 tag:
  #   curl -sL https://github.com/aaron-nall/asciiquarium/archive/refs/tags/v1.2.tar.gz | sha256sum
  sha256 "PLACEHOLDER"
  license "GPL-2.0-or-later"

  head "https://github.com/aaron-nall/asciiquarium.git", branch: "main"

  depends_on "perl"

  resource "Curses" do
    url "https://cpan.metacpan.org/authors/id/G/GI/GIRAFFED/Curses-1.45.tar.gz"
    sha256 "84221e0013a2d64a0bae6a32bb44b1ae5734d2cb0465fb89af3e3abd6e05aeb2"
  end

  resource "Term::Animation" do
    url "https://cpan.metacpan.org/authors/id/K/KB/KBAUCOM/Term-Animation-2.6.tar.gz"
    sha256 "7d5c3c2d4f9b657a8b1dce7f5e2cbbe02ada2e97c72f3a0304bf3c99d084b045"
  end

  def install
    ENV.prepend_create_path "PERL5LIB", libexec/"lib/perl5"

    resources.each do |r|
      r.stage do
        system "perl", "Makefile.PL", "INSTALL_BASE=#{libexec}"
        system "make", "install"
      end
    end

    bin.install "asciiquarium"
    bin.env_script_all_files(libexec/"bin", PERL5LIB: ENV["PERL5LIB"])
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/asciiquarium --help")
  end
end
