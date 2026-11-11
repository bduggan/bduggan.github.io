#!/usr/bin/env raku

use Slang::Quotes;

my @files;
for 'old-design-docs'.IO.dir(test => *.ends-with('.pod')) -> $f  {
  my $name = $f.basename.subst('.pod', '');
  my $out = "$name.html";
  shell "pod2html --css=style.css --title=$name $f > $out";

  my $html = $out.IO.slurp;
  $html = $html.subst(
    '<ul id="index">',
    '<ul id="index"><li class="home"><a href="index.html">&larr; old design docs</a></li>',
  );
  $html = $html.subst(
    '<meta http-equiv="content-type"',
    '<meta name="viewport" content="width=device-width, initial-scale=1" /><meta http-equiv="content-type"',
  );
  $out.IO.spurt: $html;

  push @files, $out;
}

'index.html'.IO.spurt: qq:to/HTML/;
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>old design docs</title>
<link rel="stylesheet" href="style.css">
</head>
<body>
<ul class="site-nav">
<li class="home"><a href="index.html">old design docs</a></li>
{
  @files.sort.map(
    -> $file { my $label = $file.subst('.html', '').trim; 〝<li><a href="$file">{$label}</a></li>〞 }
  )
}
</ul>
<main>
<h1>old design docs</h1>
<p>
Generated from <a href="https://github.com/Raku/old-design-docs/">https://github.com/Raku/old-design-docs/</a>
</p>
<p>
The Perl&nbsp;6 / Raku design documents, also known as the Synopses.
</p>
</main>
</body>
</html>
HTML
