# Създава електронните книги (EPUB, PDF, MOBI) на двата езика в папка download.
# Нужни са Pandoc и Calibre:
#   winget install JohnMacFarlane.Pandoc
#   winget install calibre.calibre
# Употреба: pwsh ./download/build.ps1 [-Languages bg,en] [-Formats epub,pdf,mobi]

param(
    [ValidateSet('bg', 'en')][string[]]$Languages = @('bg', 'en'),
    [ValidateSet('epub', 'pdf', 'mobi')][string[]]$Formats = @('epub', 'pdf', 'mobi')
)

$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [Text.Encoding]::UTF8
$out = $PSScriptRoot
$root = Split-Path $out -Parent
$repo = 'https://github.com/bfu-cs104/CS104'

function Find-Tool([string]$name, [string[]]$candidates) {
    $cmd = Get-Command $name -ErrorAction SilentlyContinue
    if ($cmd) { return $cmd.Source }
    foreach ($c in $candidates) { if (Test-Path $c) { return $c } }
    throw "Липсва програмата $name. Вижте началото на build.ps1."
}

$pandoc = Find-Tool 'pandoc' @("$env:LOCALAPPDATA\Pandoc\pandoc.exe", "$env:ProgramFiles\Pandoc\pandoc.exe")
$ebookConvert = Find-Tool 'ebook-convert' @("$env:ProgramFiles\Calibre2\ebook-convert.exe")

$calibreDebug = Join-Path (Split-Path $ebookConvert -Parent) 'calibre-debug.exe'

# Calibre рисува по една глава на процесорно ядро и се отказва, ако глава чака над 60 секунди.
# При много ядра главите си пречат и PDF понякога не се създава, затова броят им е ограничен.
$pdfScript = @'
import os, sys
import calibre.ebooks.pdf.html_writer as writer
writer.detect_ncpus = lambda: min(4, os.cpu_count() or 1)
from calibre.ebooks.conversion.cli import main
sys.exit(main(['ebook-convert'] + sys.argv[1:]))
'@

$meta = @{
    bg = @{
        Title       = 'CS104 Програмиране'
        Author      = 'Димитър Минчев'
        Publisher   = 'Бургаски свободен университет'
        Description = 'Учебник по програмиране на езика C++ по дисциплината CS104 „Програмиране“ в Бургаски свободен университет: от първата програма до динамичните структури, стандартната библиотека и качеството на кода. Съдържа 14 лекции с примери и контролни въпроси и 50 упражнения с решения.'
        Toc         = 'Съдържание'
    }
    en = @{
        Title       = 'CS104 Programming'
        Author      = 'Dimitar Minchev'
        Publisher   = 'Burgas Free University'
        Description = 'A textbook on programming in C++ for the course CS104 “Programming” at Burgas Free University: from the first program to dynamic data structures, the standard library and code quality. It contains 14 lectures with examples and review questions, and 50 exercises with solutions.'
        Toc         = 'Contents'
    }
}
# Попълнете номерата, когато бъдат издадени. Без номер книгата ползва адреса на хранилището.
$isbn = @{ pdf = ''; mobi = ''; epub = '' }

$css = @'
body { font-family: "Segoe UI", "Noto Sans", sans-serif; line-height: 1.45; color: #101A3D; }
h1, h2, h3, h4 { color: #101A3D; line-height: 1.2; page-break-after: avoid; }
h1 { color: #1B3CC9; page-break-before: always; }
a { color: #1B3CC9; }
pre, code { font-family: "Consolas", "DejaVu Sans Mono", monospace; font-size: 0.95em; }
pre code { font-size: 1em; }
pre { background: #F3F6FF; border-left: 4px solid #1B3CC9; padding: 0.6em 0.8em; white-space: pre-wrap; word-wrap: break-word; page-break-inside: avoid; }
.code-title { font-size: 0.85em; font-weight: bold; color: #1B3CC9; margin-top: 1em; page-break-after: avoid; }
.hint { background: #E9EFFF; border-left: 4px solid #1B3CC9; padding: 0.1em 0.9em; margin: 1em 0; }
.hint-warning { background: #FFF1DF; border-color: #FF9A2E; }
.hint-danger { background: #FDE9EA; border-color: #C62F3B; }
.hint-success { background: #E6F4EC; border-color: #1F7F52; }
.answer { border: 1px solid #A9BFFF; padding: 0.1em 0.9em; margin: 1em 0; }
.answer-title { font-weight: bold; color: #1B3CC9; page-break-after: avoid; }
.figure { text-align: center; margin: 1em 0; page-break-inside: avoid; }
.caption { font-size: 0.85em; text-align: center; }
img { max-width: 100%; max-height: 24cm; }
nav ol, #toc ol { list-style-type: none; padding-left: 1.2em; }
table { border-collapse: collapse; margin: 1em 0; }
th, td { border: 1px solid #A9BFFF; padding: 0.25em 0.5em; vertical-align: top; }
th { background: #E9EFFF; }
'@

# Котва на страница в общата книга: lectures/05-loops.md -> page-lectures-05-loops
function Get-PageId([string]$path) { 'page-' + ($path -replace '\.md$', '' -replace '[\\/]', '-').ToLower() }

# Превежда една страница от синтаксиса на GitBook към Markdown за Pandoc.
# Кодът между ``` остава непроменен.
function Convert-Page([string]$text, [string]$path, [string]$title, [Collections.Generic.HashSet[string]]$pages, [string]$lang) {
    $dir = (Split-Path $path -Parent) -replace '\\', '/'
    # Път от страницата до друг файл, отнесен към папката на езика
    $resolve = {
        param($link)
        $stack = New-Object Collections.Generic.List[string]
        foreach ($p in "$dir/$link".Split('/')) {
            if ($p -eq '..') { $stack.RemoveAt($stack.Count - 1) } elseif ($p -and $p -ne '.') { $stack.Add($p) }
        }
        $stack -join '/'
    }
    $text = $text -replace "`r`n", "`n" -replace '(?s)\A---\n.*?\n---\n', ''
    $result = New-Object Collections.Generic.List[string]
    $code = $false; $titled = $false
    foreach ($line in $text.Split("`n")) {
        if ($line -match '^\s*```') { $code = -not $code; $result.Add($line); continue }
        if ($code) { $result.Add($line); continue }

        if ($line -match '^\{% hint style="(\w+)" %\}$') { $result.AddRange([string[]]@('', "::: {.hint .hint-$($Matches[1])}")); continue }
        if ($line -match '^\{% endhint %\}$') { $result.AddRange([string[]]@(':::', '')); continue }
        if ($line -match '^\{% code title="([^"]*)".*%\}$') {
            $result.AddRange([string[]]@('', '::: {.code-title}', [regex]::Replace($Matches[1], '([\\`*_<>\[\]])', '\$1'), ':::', '')); continue
        }
        # Колоните се нареждат една под друга
        if ($line -match '^\{% (end)?(code|columns?)\b.*%\}$') { $result.Add(''); continue }
        if ($line -match '^\{%') { throw "Непознат блок на GitBook в ${lang}/${path}: $line" }

        if ($line -eq '<details>') { $result.AddRange([string[]]@('', '::: {.answer}')); continue }
        if ($line -eq '</details>') { $result.AddRange([string[]]@('', ':::', '')); continue }
        if ($line -match '^<summary>(.*)</summary>$') { $result.AddRange([string[]]@('::: {.answer-title}', $Matches[1], ':::')); continue }

        if ($line -match '^<figure><img src="([^"]+)" alt="([^"]*)".*?><figcaption>(.*)</figcaption></figure>$') {
            $src, $alt, $caption = $Matches[1], $Matches[2], ($Matches[3] -replace '</?p>', '')
            if ($src -match '(^|/)cover\.png$') { continue }   # корицата вече е на първата страница
            $alt = [Net.WebUtility]::HtmlDecode($alt) -replace '([\\\[\]*_`<>])', '\$1'
            $result.AddRange([string[]]@('', '::: {.figure}', "![$alt]($(& $resolve $src))", ''))
            if ($caption) { $result.AddRange([string[]]@('::: {.caption}', $caption, ':::')) }
            $result.AddRange([string[]]@(':::', '')); continue
        }

        # Първото заглавие е на страницата; останалите запазват котвите си
        if (-not $titled -and $line -match '^# ') { $result.Add("# $title {#$(Get-PageId $path)}"); $titled = $true; continue }
        $line = $line -replace '^(#+ .*?)\s*<a href="#[^"]*" id="([^"]+)"></a>\s*$', '$1 {#$2}'

        # Връзките към страници от книгата стават вътрешни, а към други файлове сочат към GitHub
        $line = [regex]::Replace($line, '(?<!!)\[([^\]]*)\]\((?!https?:|mailto:|#)([^)\s#]+)(#[^)\s]+)?\)', {
                param($m)
                $target = & $resolve $m.Groups[2].Value
                if (-not $pages.Contains($target)) { return "[$($m.Groups[1].Value)]($repo/blob/main/$lang/$target)" }
                $anchor = if ($m.Groups[3].Success) { $m.Groups[3].Value } else { '#' + (Get-PageId $target) }
                "[$($m.Groups[1].Value)]($anchor)"
            })
        $result.Add($line)
    }
    if ($code) { throw "Незатворен блок с код в ${lang}/$path" }
    return $result -join "`n"
}

$tmp = Join-Path ([IO.Path]::GetTempPath()) "cs104-build-$PID"
New-Item -ItemType Directory -Force $tmp | Out-Null
$utf8 = New-Object Text.UTF8Encoding($false)

try {
    foreach ($lang in $Languages) {
        $m = $meta[$lang]
        $src = Join-Path $root $lang
        $cover = Join-Path $out "${lang}_book_cover.png"
        Write-Host "== $lang =="

        # Страниците следват реда на SUMMARY.md
        $section = ''
        $entries = foreach ($line in Get-Content (Join-Path $src 'SUMMARY.md') -Encoding UTF8) {
            if ($line -match '^## (.+)$') { $section = $Matches[1].Trim(); continue }
            if ($line -notmatch '^\s*\*\s+\[(.+)\]\(([^)\s]+)(?:\s+"([^"]*)")?\)\s*$') { continue }
            $title = if ($Matches[3]) { $Matches[3] } else { $Matches[1] }
            $path = $Matches[2]
            # Темите на упражненията се повтарят с тези на лекциите
            if ($path -like 'exercises/*') { $title = "${section}: $title" }
            [pscustomobject]@{ Title = $title; Path = $path }
        }
        if (-not $entries) { throw "Няма страници в $lang/SUMMARY.md" }
        $pages = New-Object Collections.Generic.HashSet[string]
        foreach ($e in $entries) { [void]$pages.Add($e.Path) }
        $parts = foreach ($e in $entries) {
            Convert-Page (Get-Content (Join-Path $src $e.Path) -Raw -Encoding UTF8) $e.Path $e.Title $pages $lang
        }
        $md = Join-Path $tmp "$lang.md"
        [IO.File]::WriteAllText($md, ($parts -join "`n`n"), $utf8)

        $cssFile = Join-Path $tmp 'book.css'
        [IO.File]::WriteAllText($cssFile, $css, $utf8)

        $pdfScriptFile = Join-Path $tmp 'pdf.py'
        [IO.File]::WriteAllText($pdfScriptFile, $pdfScript, $utf8)

        $common = @(
            '--from', 'commonmark+pipe_tables+fenced_divs+attributes+gfm_auto_identifiers+strikeout+raw_html',
            '--toc', '--toc-depth=2', '--split-level=1',
            '--resource-path', $src, '--css', $cssFile,
            '--metadata', "title=$($m.Title)", '--metadata', "author=$($m.Author)",
            '--metadata', "lang=$lang", '--metadata', "publisher=$($m.Publisher)",
            '--metadata', "description=$($m.Description)", '--metadata', "toc-title=$($m.Toc)",
            '--metadata', 'rights=MIT', '--metadata', "date=$(Get-Date -Format yyyy)",
            '--epub-cover-image', $cover
        )

        # Крайният EPUB носи своя ISBN; за PDF и MOBI се прави междинен EPUB с техния
        foreach ($fmt in $Formats) {
            $id = if ($isbn[$fmt]) { "urn:isbn:$($isbn[$fmt])" } else { "$repo/tree/main/$lang" }
            $epub = if ($fmt -eq 'epub') { Join-Path $out "${lang}_book.epub" } else { Join-Path $tmp "$lang-$fmt.epub" }
            & $pandoc $md @common '--metadata' "identifier=$id" -o $epub
            if ($LASTEXITCODE) { throw "Грешка в pandoc: $lang $fmt" }
            if ($fmt -eq 'epub') { Write-Host "  $epub"; continue }

            $target = Join-Path $out "${lang}_book.$fmt"
            Remove-Item $target -ErrorAction SilentlyContinue
            $convArgs = @($epub, $target, '--cover', $cover, '--language', $lang)
            if ($isbn[$fmt]) { $convArgs += @('--isbn', $isbn[$fmt]) }
            if ($fmt -eq 'pdf') {
                $convArgs += @('--paper-size', 'a4', '--pdf-page-numbers',
                    '--pdf-default-font-size', '14', '--pdf-mono-font-size', '12',
                    '--pdf-page-margin-left', '54', '--pdf-page-margin-right', '54',
                    '--pdf-page-margin-top', '54', '--pdf-page-margin-bottom', '54')
                $log = & $calibreDebug $pdfScriptFile '--' @convArgs 2>&1
            }
            else { $log = & $ebookConvert @convArgs 2>&1 }
            if ($LASTEXITCODE -or -not (Test-Path $target)) { $log | Select-Object -Last 15 | Out-Host; throw "Грешка в ebook-convert: $lang $fmt" }
            Write-Host "  $target"
        }
    }
}
finally {
    Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue
}
