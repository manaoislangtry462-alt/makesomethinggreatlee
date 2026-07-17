param(
  [string]$ProjectRoot = (Resolve-Path "$PSScriptRoot\..").Path,
  [string]$FfmpegPath = ""
)

$ErrorActionPreference = "Stop"

$assetsDir = Join-Path $ProjectRoot "assets"
$frameDir = Join-Path $assetsDir "demo-video-frames"
New-Item -ItemType Directory -Force -Path $assetsDir | Out-Null

$pptxPath = Join-Path $assetsDir "demo-video-slides.pptx"
$mp4Path = Join-Path $assetsDir "demo-video.mp4"

$msoTrue = -1
$msoFalse = 0
$ppLayoutBlank = 12
$ppEffectFade = 1793

function Resolve-FfmpegPath {
  param([string]$Candidate)

  if ($Candidate -and (Test-Path -LiteralPath $Candidate)) {
    return (Resolve-Path $Candidate).Path
  }

  $command = Get-Command ffmpeg -ErrorAction SilentlyContinue
  if ($command) {
    return $command.Source
  }

  $staticModule = Join-Path $env:TEMP "codex-ffmpeg-static\node_modules\ffmpeg-static"
  if ((Test-Path -LiteralPath $staticModule) -and (Get-Command node -ErrorAction SilentlyContinue)) {
    return (& node -e "console.log(require(process.argv[1]))" $staticModule)
  }

  throw "ffmpeg was not found. Install ffmpeg or run: npm.cmd install --prefix `$env:TEMP\codex-ffmpeg-static ffmpeg-static"
}

function Add-TextBox {
  param(
    [object]$Slide,
    [string]$Text,
    [double]$Left,
    [double]$Top,
    [double]$Width,
    [double]$Height,
    [double]$FontSize,
    [int]$Color,
    [bool]$Bold = $false
  )

  $shape = $Slide.Shapes.AddTextbox(1, $Left, $Top, $Width, $Height)
  $shape.TextFrame2.TextRange.Text = $Text
  $shape.TextFrame2.TextRange.Font.NameFarEast = "Microsoft YaHei"
  $shape.TextFrame2.TextRange.Font.Name = "Microsoft YaHei"
  $shape.TextFrame2.TextRange.Font.Size = $FontSize
  $shape.TextFrame2.TextRange.Font.Fill.ForeColor.RGB = $Color
  if ($Bold) {
    $shape.TextFrame2.TextRange.Font.Bold = $msoTrue
  }
  $shape.TextFrame2.WordWrap = $msoTrue
  return ,$shape
}

function Add-Panel {
  param(
    [object]$Slide,
    [double]$Left,
    [double]$Top,
    [double]$Width,
    [double]$Height
  )

  $shape = $Slide.Shapes.AddShape(1, $Left, $Top, $Width, $Height)
  $shape.Fill.ForeColor.RGB = 16777215
  $shape.Line.ForeColor.RGB = 15391455
  $shape.Line.Weight = 1.5
  return ,$shape
}

function Add-Bar {
  param(
    [object]$Slide,
    [string]$Label,
    [string]$Value,
    [double]$Percent,
    [double]$Top,
    [int]$Color
  )

  Add-TextBox $Slide $Label 170 $Top 200 28 20 1642812 $true | Out-Null
  $track = $Slide.Shapes.AddShape(5, 390, ($Top + 6), 500, 14)
  $track.Fill.ForeColor.RGB = 15198183
  $track.Line.Visible = $msoFalse
  $bar = $Slide.Shapes.AddShape(5, 390, ($Top + 6), (500 * $Percent), 14)
  $bar.Fill.ForeColor.RGB = $Color
  $bar.Line.Visible = $msoFalse
  Add-TextBox $Slide $Value 915 $Top 100 28 20 5000268 $true | Out-Null
}

function Set-SlideTiming {
  param(
    [object]$Slide,
    [double]$Seconds
  )

  $Slide.SlideShowTransition.AdvanceOnTime = $msoTrue
  $Slide.SlideShowTransition.AdvanceTime = $Seconds
  $Slide.SlideShowTransition.EntryEffect = $ppEffectFade
}

function New-Slide {
  param(
    [object]$Presentation,
    [string]$Title,
    [string]$Subtitle,
    [double]$Seconds
  )

  $slide = $Presentation.Slides.Add($Presentation.Slides.Count + 1, $ppLayoutBlank)
  $slide.Background.Fill.ForeColor.RGB = 16513272
  Add-TextBox $slide "高中语文单次考试成绩分析 Skill" 72 42 700 34 18 1013358 $true | Out-Null
  Add-TextBox $slide $Title 72 112 900 100 46 1642812 $true | Out-Null
  Add-TextBox $slide $Subtitle 74 220 880 72 24 4994628 $false | Out-Null
  Set-SlideTiming $slide $Seconds
  return ,$slide
}

$pp = New-Object -ComObject PowerPoint.Application
$pp.Visible = $msoTrue
$presentation = $pp.Presentations.Add($msoTrue)
$presentation.PageSetup.SlideWidth = 1280
$presentation.PageSetup.SlideHeight = 720

$slide = New-Slide $presentation "从成绩表到讲评课决策" "教师面对的不只是总分排名，而是一整张小题分表。" 6
Add-Panel $slide 74 330 1040 230 | Out-Null
Add-TextBox $slide "输入：脱敏小题分表" 126 382 330 42 28 2034314 $true | Out-Null
Add-TextBox $slide "输出：模块短板 / 学生分层 / 作文诊断 / 讲评优先级" 126 438 820 42 28 2034314 $true | Out-Null

$slide = New-Slide $presentation "读取考试字段" "识别小题分、作文分和总分，公开展示时自动使用脱敏编号。" 8
Add-Panel $slide 88 330 1000 230 | Out-Null
Add-TextBox $slide "考号后4位" 130 384 170 36 24 1642812 $true | Out-Null
Add-TextBox $slide "S01" 330 384 120 36 24 1013358 $true | Out-Null
Add-TextBox $slide "小题分：1、2、3、……、23" 130 440 500 36 24 1642812 $true | Out-Null
Add-TextBox $slide "总分：150 分制" 130 496 320 36 24 1642812 $true | Out-Null

$slide = New-Slide $presentation "模块得分率诊断" "把题目归入语文模块，先找到全班共性短板。" 10
Add-Panel $slide 100 315 980 300 | Out-Null
Add-Bar $slide "语言文字运用" "24.3%" 0.243 370 1020927
Add-Bar $slide "默写" "44.8%" 0.448 420 1020927
Add-Bar $slide "文言文" "45.8%" 0.458 470 1020927
Add-Bar $slide "文学类文本" "54.0%" 0.540 520 1013358
Add-Bar $slide "作文" "70.9%" 0.709 570 9067041

$slide = New-Slide $presentation "共性短板题" "低于 60% 或全班最低得分题，优先进入讲评课。" 10
Add-Panel $slide 100 326 980 250 | Out-Null
Add-TextBox $slide "13（2） 文言文：得分率 8.9%" 150 378 760 36 27 1642812 $true | Out-Null
Add-TextBox $slide "21 语言文字运用：得分率 9.5%" 150 438 760 36 27 1642812 $true | Out-Null
Add-TextBox $slide "13（1） 文言文：得分率 14.9%" 150 498 760 36 27 1642812 $true | Out-Null

$slide = New-Slide $presentation "学生分层" "按 150 分语文总分划分跟进层级，让名单更有行动方向。" 11
Add-Panel $slide 90 326 1010 250 | Out-Null
Add-TextBox $slide "高分潜力：105-119" 140 380 350 34 25 1013358 $true | Out-Null
Add-TextBox $slide "重点冲刺：95-104" 140 434 350 34 25 2034314 $true | Out-Null
Add-TextBox $slide "可提升临界：85-94" 140 488 350 34 25 2034314 $true | Out-Null
Add-TextBox $slide "基础补救：70-84" 610 380 350 34 25 1020927 $true | Out-Null
Add-TextBox $slide "重点关注：<70" 610 434 350 34 25 1020927 $true | Out-Null

$slide = New-Slide $presentation "作文单独诊断" "作文不能只跟着总分走，需要单独识别提分对象。" 9
Add-Panel $slide 120 326 940 250 | Out-Null
Add-TextBox $slide "作文重点关注：45 分以下" 170 392 650 38 30 1020927 $true | Out-Null
Add-TextBox $slide "作文临界提升：45-48 分" 170 466 650 38 30 1020927 $true | Out-Null

$slide = New-Slide $presentation "让数据回到教学行动" "最终输出：模块短板、学生分层、作文关注名单和讲评课优先级。" 6
Add-TextBox $slide "GitHub: gaokao-chinese-score-analysis" 74 596 800 34 22 5000268 $true | Out-Null

$presentation.SaveAs($pptxPath)
New-Item -ItemType Directory -Force -Path $frameDir | Out-Null
Get-ChildItem -LiteralPath $frameDir -File -ErrorAction SilentlyContinue | Remove-Item -Force

for ($i = 1; $i -le $presentation.Slides.Count; $i++) {
  $framePath = Join-Path $frameDir ("slide{0:D2}.png" -f $i)
  $presentation.Slides.Item($i).Export($framePath, "PNG", 1280, 720)
}

$presentation.Close()
$pp.Quit()
[System.Runtime.InteropServices.Marshal]::ReleaseComObject($presentation) | Out-Null
[System.Runtime.InteropServices.Marshal]::ReleaseComObject($pp) | Out-Null
[GC]::Collect()
[GC]::WaitForPendingFinalizers()

if (Test-Path $mp4Path) {
  Remove-Item -LiteralPath $mp4Path -Force
}

$durations = @(6, 8, 10, 10, 11, 9, 6)
$concatPath = Join-Path $frameDir "concat.txt"
$concatLines = New-Object System.Collections.Generic.List[string]

for ($i = 1; $i -le $durations.Count; $i++) {
  $framePath = (Join-Path $frameDir ("slide{0:D2}.png" -f $i)).Replace("\", "/")
  $concatLines.Add("file '$framePath'")
  $concatLines.Add("duration $($durations[$i - 1])")
}

$lastFramePath = (Join-Path $frameDir "slide07.png").Replace("\", "/")
$concatLines.Add("file '$lastFramePath'")
[System.IO.File]::WriteAllLines($concatPath, $concatLines, [System.Text.UTF8Encoding]::new($false))

$ffmpeg = Resolve-FfmpegPath $FfmpegPath
& $ffmpeg -y -f concat -safe 0 -i $concatPath -vf "fps=30,format=yuv420p" -movflags +faststart $mp4Path

if (-not (Test-Path $mp4Path)) {
  throw "MP4 was not created: $mp4Path"
}

Remove-Item -LiteralPath $frameDir -Recurse -Force
Get-Item $pptxPath, $mp4Path | Select-Object FullName, Length
