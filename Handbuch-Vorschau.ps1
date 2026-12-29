# Windows PowerShell 5.1 compatible
param([switch]$OhneBrowser)
$ErrorActionPreference = 'Stop'
$docs = Join-Path $PSScriptRoot 'docs'
$out = Join-Path $PSScriptRoot '.handbuch-vorschau'
New-Item -ItemType Directory -Force -Path $out | Out-Null
Copy-Item "$docs/assets","$docs/images","$docs/favicon.ico" $out -Recurse -Force

# Die Vorschau liegt flach auf der Festplatte und benötigt keinen Webserver.
$pages = @{}
foreach ($file in Get-ChildItem "$docs/*.md" -Exclude README.md) {
    $source = Get-Content -LiteralPath $file.FullName -Raw -Encoding UTF8
    if ($source -notmatch '(?s)^---\r?\ntitle: "?(?<title>[^"\r\n]+)"?\r?\npermalink: (?<url>\S+)\r?\n---\r?\n(?<body>.*)') {
        throw "Ungültiger Seitenkopf in $file"
    }
    $pages[$Matches.url] = @{
        Title = [Net.WebUtility]::HtmlEncode($Matches.title)
        File = $file.BaseName + '.html'
        Body = $Matches.body
    }
}

function Resolve-LocalLink([string]$url) {
    $path, $fragment = $url -split '#', 2
    if (!$pages.ContainsKey($path)) {
        $asset = $path.TrimStart('/')
        if (!(Test-Path -LiteralPath (Join-Path $docs $asset))) { throw "Fehlendes Ziel $url" }
        return $asset
    }
    $link = $pages[$path].File
    if ($fragment) { $link += '#' + $fragment }
    return $link
}

function Expand-LocalLinks([string]$text) {
    [regex]::Replace($text, "\{\{ '(/[^']*)' \| relative_url \}\}", {
        param($m)
        Resolve-LocalLink $m.Groups[1].Value
    })
}

# ConvertFrom-Markdown is only available in PowerShell 7. This small renderer
# covers the Markdown used by the handbook and keeps the preview dependency-free.
function ConvertTo-HandbuchHtml([string]$markdown) {
    $lines = $markdown -split "`r?`n"
    $result = New-Object System.Collections.Generic.List[string]
    $listType = $null
    $paragraph = New-Object System.Collections.Generic.List[string]

    function Flush-HandbuchParagraph {
        if ($paragraph.Count -gt 0) {
            $content = [string]::Join('@@HANDBRUCH@@', $paragraph.ToArray())
            $result.Add('<p>' + (Convert-HandbuchInline $content) + '</p>')
            $paragraph.Clear()
        }
    }
    function Close-HandbuchList {
        if ($listType) { $result.Add('</' + $listType + '>'); $listType = $null }
    }
    function Convert-HandbuchInline([string]$value) {
        $value = [Net.WebUtility]::HtmlEncode($value)
        $value = $value.Replace('@@HANDBRUCH@@', '<br />')
        $value = [regex]::Replace($value, '!\[([^\]]*)\]\(([^)]+)\)', '<img alt="$1" src="$2" />')
        $value = [regex]::Replace($value, '\[([^\]]+)\]\(([^)]+)\)', '<a href="$2">$1</a>')
        $value = [regex]::Replace($value, '\*\*(.+?)\*\*', '<strong>$1</strong>')
        $value = [regex]::Replace($value, '`([^`]+)`', '<code>$1</code>')
        return $value
    }

    foreach ($line in $lines) {
        if ($line -match '^\s*$') { Flush-HandbuchParagraph; Close-HandbuchList; continue }
        # Preserve the raw HTML used for external store badges and other embeds.
        if ($line -match '^\s*</?(?:a|img)\b') {
            Flush-HandbuchParagraph; Close-HandbuchList
            $result.Add($line.Trim())
            continue
        }
        if ($line -match '^(#{1,6})\s+(.+)$') {
            Flush-HandbuchParagraph; Close-HandbuchList
            $level = $Matches[1].Length
            $heading = Convert-HandbuchInline $Matches[2]
            $result.Add('<h' + $level + '>' + $heading + '</h' + $level + '>')
            continue
        }
        if ($line -match '^\s*[-*+]\s+(.+)$') {
            Flush-HandbuchParagraph
            if ($listType -ne 'ul') { Close-HandbuchList; $listType = 'ul'; $result.Add('<ul>') }
            $result.Add('<li>' + (Convert-HandbuchInline $Matches[1]) + '</li>')
            continue
        }
        Flush-HandbuchParagraph; Close-HandbuchList
        if ($line -match '^!\[([^\]]*)\]\(([^)]+)\)\s*$') {
            $result.Add('<p><img alt="' + [Net.WebUtility]::HtmlEncode($Matches[1]) + '" src="' + $Matches[2] + '" /></p>')
        } else { $paragraph.Add($line.TrimEnd()) }
    }
    Flush-HandbuchParagraph; Close-HandbuchList
    return [pscustomobject]@{ Html = [string]::Join("`n", $result.ToArray()) }
}

$layout = Expand-LocalLinks (Get-Content "$docs/_layouts/handbuch.html" -Raw -Encoding UTF8)
foreach ($line in Get-Content "$docs/_config.yml" -Encoding UTF8) {
    if ($line -match '^title: (.+)') { $layout = $layout.Replace('{{ site.title | escape }}', $Matches[1]) }
    if ($line -match '^version: "(.+)"') { $layout = $layout.Replace('{{ site.version }}', $Matches[1]) }
}

$top = $sidebar = $index = ''
foreach ($line in Get-Content "$docs/_data/navigation.yml" -Encoding UTF8) {
    if ($line -match '^(main|lmenu):') { $section = $Matches[1] }
    if ($line -match '^(\s*)- title: (.*)') {
        $label = [Net.WebUtility]::HtmlEncode($Matches[2].Trim('"'))
        $class = if ($Matches[1].Length -eq 2) { ' class="group"' } else { '' }
    }
    if ($line -match '^\s+url: (.*)') {
        $url = Resolve-LocalLink $Matches[1].Trim('"')
        $a = '<a' + $class + ' href="' + $url + '">' + $label + '</a>'
        if ($section -eq 'main') { $top += $a } else { $sidebar += $a }
    }
}

foreach ($page in $pages.Values) {
    $md = Expand-LocalLinks $page.Body
    # Kramdown attribute lists (for example {: .btn .btn--inverse}) are Jekyll
    # theme metadata and have no meaning in this standalone preview.
    $md = [regex]::Replace($md, '\s*\{: [^}\r\n]*\}', '')
    $md = $md -replace '(?m)^([^\r\n]+)\r?\n: +','**$1** — '
    $html = (ConvertTo-HandbuchHtml -markdown $md).Html
    # PowerShell entfernt Umlaute und behandelt Punkte anders als GitHub Pages.
    $page.Html = [regex]::Replace($html.Replace(' :=""', ''), '<h([1-6]) id="[^"]+">([^<]+)</h\1>', {
        param($heading)
        $level = $heading.Groups[1].Value
        $text = $heading.Groups[2].Value
        $slug = [Net.WebUtility]::HtmlDecode($text).ToLowerInvariant() -replace '[^\p{L}\p{N} _-]', '' -replace ' ', '-'
        return '<h' + $level + ' id="' + $slug + '">' + $text + '</h' + $level + '>'
    })
    if ($page.File -ne '404.html') {
        $text = [Net.WebUtility]::HtmlEncode(($page.Html -replace '<[^>]+>', ' ' -replace '\s+', ' '))
        $index += '<li data-text="' + $text + '"><a href="' + $page.File + '">' + $page.Title + '</a></li>'
    }
}
$layout = $layout.Replace('{% include hauptmenue.html %}', $top).Replace('{% include suchindex.html %}', $index)
foreach ($page in $pages.Values) {
    $nav = $sidebar.Replace('href="' + $page.File + '"', 'aria-current="page" href="' + $page.File + '"')
    $html = $layout.Replace('{% include navigation.html %}', $nav).Replace('{{ page.title | escape }}', $page.Title)
    Set-Content -LiteralPath (Join-Path $out $page.File) -Value $html.Replace('{{ content }}', $page.Html) -Encoding UTF8
}
$start = Join-Path $out 'Index.html'
Write-Host "Vorschau mit $($pages.Count) Seiten: $start"
if (!$OhneBrowser) { Start-Process $start }
