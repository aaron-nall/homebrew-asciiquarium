{ pkgs ? import <nixpkgs> {} }:

pkgs.stdenv.mkDerivation {
  pname = "asciiquarium";
  version = "1.2";
  src = ./.;

  nativeBuildInputs = [ pkgs.makeWrapper ];
  buildInputs = [ pkgs.perl ];

  dontBuild = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin
    cp asciiquarium $out/bin/asciiquarium
    chmod +x $out/bin/asciiquarium
    wrapProgram $out/bin/asciiquarium \
      --set PERL5LIB "${with pkgs.perlPackages; makePerlPath [ TermAnimation Curses ]}" \
      --prefix PATH : "${pkgs.perl}/bin"
    runHook postInstall
  '';

  meta = with pkgs.lib; {
    description = "Enjoy the mysteries of the sea from the safety of your own terminal";
    homepage = "https://robobunny.com/projects/asciiquarium/";
    license = licenses.gpl2Plus;
    platforms = platforms.unix;
    mainProgram = "asciiquarium";
  };
}
