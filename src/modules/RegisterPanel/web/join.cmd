<# : batch portion
@echo off
rem WoW Forever one-click join. This cmd part only starts the PowerShell part below.
setlocal
title WoW Forever - join __SERVER_NAME__
set "WFJ_SELF=%~f0"
powershell.exe -NoProfile -STA -Command "iex ([IO.File]::ReadAllText($env:WFJ_SELF))"
set WFJ_RC=%errorlevel%
echo.
pause
exit /b %WFJ_RC%
#>

# Made by the server's register page for "__SERVER_NAME__". It finds the WoW Forever launcher (or downloads it when you
# say so), opens Multiplayer > Join a friend, pastes the join code below and presses Join. The launcher itself then checks
# the server's certificate against the code and asks Windows once to trust it. Nothing else on this PC is changed.

$ErrorActionPreference = 'Stop'
$JoinCode    = '__JOIN_CODE__'
$ServerName  = '__SERVER_NAME__'
$LauncherUrl = '__LAUNCHER_URL__'
$ExeName     = 'WoWForeverLauncher.exe'

$German = (Get-UICulture).TwoLetterISOLanguageName -eq 'de'
function Txt([string]$en, [string]$de) {
    if (-not $German) { return $en }
    $de.Replace('{ae}', [string][char]0xE4).Replace('{oe}', [string][char]0xF6).Replace('{ue}', [string][char]0xFC).Replace('{ss}', [string][char]0xDF).Replace('{Ue}', [string][char]0xDC)
}
function Say([string]$en, [string]$de, [string]$color = 'Gray') { Write-Host (Txt $en $de) -ForegroundColor $color }

Write-Host ''
Write-Host '  WoW Forever' -ForegroundColor Yellow
Say "  Join $ServerName" "  $ServerName beitreten" 'Yellow'
Write-Host ''

# ------------------------------------------------------------------------------------------------ newer code?
# The script remembers the code it used. Next time it asks the server whether that code was replaced (after an update or
# a new address) and offers the new one. The server only answers for a code it handed out itself.
$PanelUrl  = '__PANEL_URL__'
$StateDir  = Join-Path $env:LOCALAPPDATA 'WoWForever'
$StateFile = Join-Path $StateDir ('join-' + (($PanelUrl + '-' + $ServerName) -replace '[^A-Za-z0-9]', '_') + '.txt')
$known = ''
if (Test-Path -LiteralPath $StateFile) { try { $known = ([IO.File]::ReadAllText($StateFile)).Trim() } catch { } }
if ($PanelUrl -match '^https?://') {
    foreach ($code in (@($known, $JoinCode) | Where-Object { $_ } | Select-Object -Unique)) {
        # 403 (a code the server does not know or no longer forwards) or no answer: try the next one
        try { $answer = Invoke-RestMethod -Method Post -Uri "$PanelUrl/api/joincode" -Body @{ code = $code } -TimeoutSec 15 -UseBasicParsing }
        catch { continue }
        if ($answer.state -eq 'current') { $JoinCode = $code; break }
        if ($answer.state -eq 'new' -and $answer.joinCode) {
            Say "$ServerName has a new join code (the old one was replaced, for example after an update)." `
                "$ServerName hat einen neuen Beitrittscode (der alte wurde ersetzt, z. B. nach einem Update)." 'Yellow'
            Write-Host "  $($answer.joinCode)" -ForegroundColor Cyan
            $yes = (Read-Host (Txt 'Use the new code? [Y/N]' 'Neuen Code {ue}bernehmen? [J/N]')).Trim().ToUpperInvariant()
            if ($yes -eq 'Y' -or $yes -eq 'J') { $JoinCode = [string]$answer.joinCode; Say 'New code taken.' 'Neuer Code {ue}bernommen.' 'Green' }
            else { $JoinCode = $code }
            break
        }
    }
}
try { New-Item -ItemType Directory -Force -Path $StateDir | Out-Null; [IO.File]::WriteAllText($StateFile, $JoinCode) } catch { }

# 0. the code also goes to the clipboard: whatever happens below, Ctrl+V in Join a friend works
try { Set-Clipboard -Value $JoinCode; Say 'Join code copied to the clipboard.' 'Beitrittscode in die Zwischenablage kopiert.' } catch { }

# ------------------------------------------------------------------------------------------------ 1. find the launcher
function Find-Launcher {
    $running = Get-Process -Name 'WoWForeverLauncher' -ErrorAction SilentlyContinue | Where-Object { $_.Path } | Select-Object -First 1
    if ($running) { return $running.Path }

    $places = @(
        (Split-Path -Parent $env:WFJ_SELF),
        [Environment]::GetFolderPath('Desktop'),
        (Join-Path $env:USERPROFILE 'Downloads'),
        (Join-Path $env:LOCALAPPDATA 'WoWForever'),
        'C:\WoWForever', 'D:\WoWForever', 'C:\Games\WoWForever', 'D:\Games\WoWForever', 'D:\wowserver', 'C:\wowserver')
    foreach ($p in $places) {
        if ($p -and (Test-Path -LiteralPath (Join-Path $p $ExeName))) { return (Join-Path $p $ExeName) }
    }

    # shortcuts on the desktop and in the start menu
    $shell = New-Object -ComObject WScript.Shell
    $linkDirs = @([Environment]::GetFolderPath('Desktop'), [Environment]::GetFolderPath('CommonDesktopDirectory'),
        [Environment]::GetFolderPath('StartMenu'), [Environment]::GetFolderPath('CommonStartMenu'))
    foreach ($d in $linkDirs) {
        if (-not $d -or -not (Test-Path -LiteralPath $d)) { continue }
        foreach ($lnk in Get-ChildItem -LiteralPath $d -Filter '*.lnk' -Recurse -ErrorAction SilentlyContinue) {
            try {
                $target = $shell.CreateShortcut($lnk.FullName).TargetPath
                if ($target -and $target.EndsWith($ExeName, [StringComparison]::OrdinalIgnoreCase) -and (Test-Path -LiteralPath $target)) { return $target }
            } catch { }
        }
    }
    return $null
}

$launcher = Find-Launcher
while (-not $launcher) {
    Say 'The WoW Forever launcher was not found on this PC.' 'Der WoW-Forever-Launcher wurde auf diesem PC nicht gefunden.' 'Yellow'
    if ($LauncherUrl) { Say '  [D] Download it now (official release page)' '  [D] Jetzt herunterladen (offizielle Release-Seite)' }
    Say '  [S] Select WoWForeverLauncher.exe myself' '  [S] WoWForeverLauncher.exe selbst ausw{ae}hlen'
    Say '  [Q] Quit' '  [Q] Beenden'
    $answer = (Read-Host '>').Trim().ToUpperInvariant()
    if ($answer -eq 'Q' -or $answer -eq 'B') { exit 1 }
    if ($answer -eq 'D' -and $LauncherUrl) {
        $dir = Join-Path $env:LOCALAPPDATA 'WoWForever'
        New-Item -ItemType Directory -Force -Path $dir | Out-Null
        $file = Join-Path $dir $ExeName
        Say "Downloading $LauncherUrl ..." "Lade $LauncherUrl herunter ..."
        try {
            [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
            $ProgressPreference = 'SilentlyContinue'
            Invoke-WebRequest -Uri $LauncherUrl -OutFile $file -UseBasicParsing
            Unblock-File -LiteralPath $file -ErrorAction SilentlyContinue
            $launcher = $file
        } catch { Say "Download failed: $($_.Exception.Message)" "Download fehlgeschlagen: $($_.Exception.Message)" 'Red' }
    }
    elseif ($answer -eq 'S') {
        Add-Type -AssemblyName System.Windows.Forms
        $dialog = New-Object System.Windows.Forms.OpenFileDialog
        $dialog.Filter = 'WoW Forever launcher|WoWForeverLauncher*.exe|Programs|*.exe'
        if ($dialog.ShowDialog() -eq 'OK') { $launcher = $dialog.FileName }
    }
}
Say "Launcher: $launcher" "Launcher: $launcher"

# ------------------------------------------------------------------------------------------------ 2. drive its window
Add-Type -AssemblyName UIAutomationClient, UIAutomationTypes
$AE    = [Windows.Automation.AutomationElement]
$Scope = [Windows.Automation.TreeScope]
function Cond($property, $value) { New-Object Windows.Automation.PropertyCondition($property, $value) }
function All([object[]]$conds) { New-Object Windows.Automation.AndCondition($conds) }
function Wait-For([scriptblock]$probe, [int]$seconds) {
    $deadline = (Get-Date).AddSeconds($seconds)
    do { $r = & $probe; if ($r) { return $r }; Start-Sleep -Milliseconds 400 } while ((Get-Date) -lt $deadline)
    return $null
}
function Press($element) { $element.GetCurrentPattern([Windows.Automation.InvokePattern]::Pattern).Invoke() }

function Fallback([string]$why) {
    Write-Host ''
    Say "Could not finish it automatically ($why)." "Das ging nicht automatisch ($why)." 'Yellow'
    Say 'Do it by hand: in the launcher open Multiplayer > Join a friend, press Ctrl+V and then Join.' 'Bitte von Hand: im Launcher Multiplayer > Join a friend {oe}ffnen, Strg+V dr{ue}cken, dann Join.'
    Say "The join code (already in the clipboard): $JoinCode" "Der Beitrittscode (schon in der Zwischenablage): $JoinCode"
    exit 2
}

try {
    $proc = Get-Process -Name 'WoWForeverLauncher' -ErrorAction SilentlyContinue | Select-Object -First 1
    if (-not $proc) {
        Say 'Starting the launcher...' 'Starte den Launcher...'
        $proc = Start-Process -FilePath $launcher -WorkingDirectory (Split-Path -Parent $launcher) -PassThru
    }

    # the main window (Avalonia, class MainWindow). A launcher hidden in the tray comes back when it is started again.
    $main = Wait-For { $AE::RootElement.FindFirst($Scope::Children, (All @((Cond $AE::ProcessIdProperty $proc.Id), (Cond $AE::ClassNameProperty 'MainWindow')))) } 90
    if (-not $main) {
        Start-Process -FilePath $launcher -WorkingDirectory (Split-Path -Parent $launcher) | Out-Null
        $main = Wait-For { $AE::RootElement.FindFirst($Scope::Children, (All @((Cond $AE::ProcessIdProperty $proc.Id), (Cond $AE::ClassNameProperty 'MainWindow')))) } 30
    }
    if (-not $main) { Fallback (Txt 'the launcher window did not appear' 'das Launcher-Fenster erschien nicht') }
    try { $main.GetCurrentPattern([Windows.Automation.WindowPattern]::Pattern).SetWindowVisualState('Normal') } catch { }

    $findJoinWindow = { $main.FindFirst($Scope::Descendants, (Cond $AE::ClassNameProperty 'JoinWindow')) }
    $join = & $findJoinWindow
    if (-not $join) {
        $multiJoin = $main.FindFirst($Scope::Descendants, (Cond $AE::AutomationIdProperty 'MultiJoin'))
        if (-not $multiJoin) {
            # the Multiplayer quick tool: the second of the picture buttons (Patch Notes, Multiplayer, Server tools, Bots),
            # found by place because its name is in the launcher's language
            $buttons = $main.FindAll($Scope::Children, (Cond $AE::ControlTypeProperty ([Windows.Automation.ControlType]::Button)))
            $tools = @($buttons | Where-Object { -not $_.Current.AutomationId -and $_.FindFirst($Scope::Children, (Cond $AE::ControlTypeProperty ([Windows.Automation.ControlType]::Image))) })
            if ($tools.Count -ge 2) { Press $tools[1] }
            $multiJoin = Wait-For { $main.FindFirst($Scope::Descendants, (Cond $AE::AutomationIdProperty 'MultiJoin')) } 10
        }
        if (-not $multiJoin) { Fallback (Txt 'Join a friend was not found' 'Join a friend wurde nicht gefunden') }
        Press $multiJoin
        $join = Wait-For $findJoinWindow 15
    }
    if (-not $join) { Fallback (Txt 'the Join a friend window did not open' 'das Fenster Join a friend ging nicht auf') }

    $box = Wait-For { $join.FindFirst($Scope::Descendants, (Cond $AE::ClassNameProperty 'TextBox')) } 10
    if (-not $box) { Fallback (Txt 'the code field was not found' 'das Code-Feld wurde nicht gefunden') }
    $box.GetCurrentPattern([Windows.Automation.ValuePattern]::Pattern).SetValue($JoinCode)
    Start-Sleep -Milliseconds 300

    $joinButton = $join.FindFirst($Scope::Descendants, (All @((Cond $AE::ControlTypeProperty ([Windows.Automation.ControlType]::Button)), (Cond $AE::ClassNameProperty 'Button'))))
    if (-not $joinButton) { Fallback (Txt 'the Join button was not found' 'der Join-Knopf wurde nicht gefunden') }
    $joinLabel = $joinButton.Current.Name
    Press $joinButton
    Say 'Join code entered and Join pressed.' 'Beitrittscode eingetragen und Join gedr{ue}ckt.' 'Green'
    Write-Host ''
    Say 'Windows now asks once whether to trust the server certificate: answer Yes.' 'Windows fragt gleich einmal, ob dem Server-Zertifikat vertraut werden soll: mit Ja antworten.' 'Cyan'
    Write-Host ''

    # 3. show what the launcher says, until it is done (its button changes, e.g. to Done) or the window closes
    $seen = @{}
    $deadline = (Get-Date).AddMinutes(4)
    while ((Get-Date) -lt $deadline) {
        Start-Sleep -Milliseconds 700
        try {
            if (-not (& $findJoinWindow)) { break }
            foreach ($t in $join.FindAll($Scope::Descendants, (Cond $AE::ControlTypeProperty ([Windows.Automation.ControlType]::Text)))) {
                $n = $t.Current.Name
                if ($n -and -not $seen.ContainsKey($n)) { $seen[$n] = 1; if ($seen.Count -gt 3) { Write-Host "  launcher: $n" } }
            }
            $b = $join.FindFirst($Scope::Descendants, (All @((Cond $AE::ControlTypeProperty ([Windows.Automation.ControlType]::Button)), (Cond $AE::ClassNameProperty 'Button'))))
            if ($b -and $b.Current.IsEnabled -and $b.Current.Name -ne $joinLabel) { break }
        } catch { break }
    }

    Write-Host ''
    Say "Done. In the launcher pick ""$ServerName"" (it is picked already when the join worked), press PLAY and log in with the account you just made." "Fertig. Im Launcher ""$ServerName"" w{ae}hlen (nach dem Beitritt schon gew{ae}hlt), PLAY dr{ue}cken und mit dem eben erstellten Konto anmelden." 'Green'
    exit 0
}
catch {
    Fallback $_.Exception.Message
}
