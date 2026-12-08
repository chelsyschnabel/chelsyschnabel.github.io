#show: doc => article(
$if(title)$
  title: [$title$],
$endif$
$if(by-author)$
  authors: (
$for(by-author)$
$if(it.name.literal)$
    ( name: [$it.name.literal$], ),
$endif$
$endfor$
  ),
$endif$
$if(lang)$
  lang: "$lang$",
$endif$
$if(footer-text)$
  footer-text: [$footer-text$],
$endif$
  doc,
)
