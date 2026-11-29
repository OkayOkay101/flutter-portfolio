import 'dart:convert';

/// A complete page showing [text] in one paragraph. [text] is escaped, so it is
/// never read as markup. The policy forbids scripts and every outside resource.
String buildTextDocument(String text) =>
    '<!DOCTYPE html>'
    '<html><head>'
    '<meta charset="utf-8">'
    '<meta http-equiv="Content-Security-Policy" '
    'content="default-src \'none\'; style-src \'unsafe-inline\'">'
    '<meta name="viewport" content="width=device-width, initial-scale=1">'
    '<style>body{font-family:sans-serif;font-size:24px;padding:12px;'
    'overflow-wrap:anywhere}</style>'
    '</head><body>'
    '<p id="text">${const HtmlEscape().convert(text)}</p>'
    '</body></html>';
