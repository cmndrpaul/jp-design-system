param([Parameter(Mandatory=$true)]
      [ValidateSet('install','verify','uninstall')][string]$Action)

$ErrorActionPreference = 'Stop'
$source = $PSScriptRoot
$skill = 'jp-design-system'
if (-not $env:USERPROFILE -or -not $env:LOCALAPPDATA) {
    throw 'USERPROFILE and LOCALAPPDATA must be set.'
}
$state = Join-Path $env:LOCALAPPDATA 'JPDS\junctions'
$agents = [ordered]@{
    'Codex' = '.agents\skills'
    'GitHub Copilot' = '.copilot\skills'
    'Cursor' = '.cursor\skills'
    'Claude Code' = '.claude\skills'
    'Gemini CLI' = '.gemini\skills'
    'OpenCode' = '.config\opencode\skills'
    'Google Antigravity' = '.gemini\config\skills'
}
$names = @($agents.Keys)

# Query the file ID of the junction itself, including when its target is missing.
Add-Type @'
using System;
using System.ComponentModel;
using System.Runtime.InteropServices;
using Microsoft.Win32.SafeHandles;

public static class JpdsLink {
    [DllImport("kernel32.dll", CharSet = CharSet.Unicode, SetLastError = true)]
    static extern SafeFileHandle CreateFile(string path, uint access, uint share,
        IntPtr security, uint disposition, uint flags, IntPtr template);

    [DllImport("kernel32.dll", SetLastError = true)]
    static extern bool GetFileInformationByHandleEx(SafeFileHandle handle,
        int infoClass, [Out] byte[] buffer, uint size);

    [DllImport("kernel32.dll", SetLastError = true)]
    static extern bool SetFileInformationByHandle(SafeFileHandle handle,
        int infoClass, ref int buffer, uint size);

    static SafeFileHandle Open(string path, uint access) {
        const uint openReparsePoint = 0x00200000;
        const uint backupSemantics = 0x02000000;
        return CreateFile(path, access, 7, IntPtr.Zero, 3,
            openReparsePoint | backupSemantics, IntPtr.Zero);
    }

    static string ReadId(SafeFileHandle handle) {
        var id = new byte[24]; // FILE_ID_INFO: volume serial and 128-bit file ID
        if (handle.IsInvalid || !GetFileInformationByHandleEx(handle, 18, id, 24))
            throw new Win32Exception(Marshal.GetLastWin32Error());
        return Convert.ToBase64String(id);
    }

    public static string Id(string path) {
        using (var handle = Open(path, 0))
            return ReadId(handle);
    }

    public static void Remove(string path, string expectedId) {
        const uint deleteAccess = 0x00010000;
        using (var handle = Open(path, deleteAccess)) {
            if (ReadId(handle) != expectedId)
                throw new InvalidOperationException("Junction changed before removal.");
            int deleteOnClose = 1;
            if (!SetFileInformationByHandle(handle, 4, ref deleteOnClose, 4))
                throw new Win32Exception(Marshal.GetLastWin32Error());
        }
    }
}
'@

function Test-Skill($root) {
    if ((Split-Path -Leaf $root) -cne $skill) {
        throw "The skill directory must be named $skill"
    }
    foreach ($file in @('SKILL.md','README.md','AGENTS.md','DESIGN_SYSTEM.md',
            'colors.md','typography.md','tokens.css','components.md','motion.md',
            'anti-slop.md','checklist.md')) {
        if (-not (Test-Path -LiteralPath (Join-Path $root $file) -PathType Leaf)) {
            throw "Missing $file in $root"
        }
    }
    $content = Get-Content -LiteralPath (Join-Path $root 'SKILL.md') -Raw
    if ($content -notmatch '\A---\r?\nname: jp-design-system\r?\ndescription: [^\r\n]+\r?\n') {
        throw "Unexpected skill metadata in $root"
    }
}

function Get-Entry($parent) {
    # A dangling link is still a collision.
    if ([IO.Directory]::Exists($parent)) {
        Get-ChildItem -LiteralPath $parent -Force -Filter $skill |
            Where-Object { $_.Name -eq $skill }
    }
}

function Update-Link($index) {
    $agent = $names[$index]
    $parent = Join-Path $env:USERPROFILE $agents[$agent]
    $path = Join-Path $parent $skill
    $receipt = Join-Path $state ("{0}.json" -f ($index + 1))
    $entry = Get-Entry $parent
    $record = $null
    if ([IO.File]::Exists($receipt)) {
        $record = Get-Content -LiteralPath $receipt -Raw | ConvertFrom-Json
    }
    $sameTarget = $entry -and ($entry.LinkType -eq 'Junction') -and
        ([string]$entry.Target -eq $source)
    $owned = $sameTarget -and $record -and ($record.Path -eq $path) -and
        ($record.Source -eq $source) -and ($record.Id -ceq [JpdsLink]::Id($path))

    if ($Action -eq 'verify') {
        if ($sameTarget) {
            Test-Skill $path
            if ($owned) { Write-Host "OK - $agent ($path)" }
            else { Write-Host "Unmanaged junction to JPDS - $agent ($path)" }
        } elseif ($entry -or $record) {
            throw "Existing entry or receipt does not match this source: $path"
        } else {
            Write-Host "Not installed - $agent"
        }
        return
    }

    if ($Action -eq 'uninstall') {
        if ($owned) {
            [JpdsLink]::Remove($path, $record.Id)
            [IO.File]::Delete($receipt)
            Write-Host "Removed junction - $agent ($path)"
        } elseif ($entry -or $record) {
            throw "Kept existing entry and receipt. Ownership could not be established: $path"
        } else {
            Write-Host "Not installed - $agent"
        }
        return
    }

    if ($owned) {
        Write-Host "Already installed - $agent ($path)"
        return
    }
    if ($entry -or $record) { throw "Kept existing entry or receipt: $path" }

    [void][IO.Directory]::CreateDirectory($state)
    [void][IO.Directory]::CreateDirectory($parent)
    $created = New-Item -ItemType Junction -Path $path -Target $source
    $id = [JpdsLink]::Id($created.FullName)
    try {
        $json = @{ Path = $path; Source = $source; Id = $id } | ConvertTo-Json -Compress
        $stream = [IO.File]::Open($receipt, [IO.FileMode]::CreateNew)
        try {
            $bytes = [Text.Encoding]::UTF8.GetBytes($json)
            $stream.Write($bytes, 0, $bytes.Length)
        } finally {
            $stream.Dispose()
        }
    } catch {
        $current = Get-Entry $parent
        if ($current -and ($current.LinkType -eq 'Junction') -and
                ([JpdsLink]::Id($path) -ceq $id)) {
            [JpdsLink]::Remove($path, $id)
        }
        throw
    }
    Write-Host "Installed junction - $agent ($path)"
}

$selection = 0..($names.Count - 1)
if ($Action -ne 'verify') {
    Write-Host "JPDS $Action - $source"
    for ($i = 0; $i -lt $names.Count; $i++) {
        Write-Host ("{0}. {1}" -f ($i + 1), $names[$i])
    }
    $answer = ([string](Read-Host 'Enter numbers separated by spaces or commas, A for all, or Enter to cancel')).Trim()
    if (-not $answer) { exit 0 }
    if ($answer -ne 'A') {
        if ($answer -notmatch '^[1-7](?:[\s,]+[1-7])*$') {
            Write-Host 'Invalid selection. No changes made.'
            exit 1
        }
        $selection = $answer -split '[\s,]+' | ForEach-Object { [int]$_ - 1 } | Select-Object -Unique
    }
}
if ($Action -ne 'uninstall') { Test-Skill $source }

$failed = $false
$sid = [Security.Principal.WindowsIdentity]::GetCurrent().User.Value
$mutex = New-Object Threading.Mutex($false, "Global\JPDS-junctions-$sid")
$locked = $false
try {
    try { $locked = $mutex.WaitOne(5000) }
    catch [Threading.AbandonedMutexException] { $locked = $true }
    if (-not $locked) { throw 'Another JPDS script is running. Try again shortly.' }
    foreach ($index in $selection) {
        try { Update-Link $index }
        catch {
            Write-Host ("{0} - {1}" -f $names[$index], $_.Exception.Message)
            $failed = $true
        }
    }
} finally {
    if ($locked) { $mutex.ReleaseMutex() }
    $mutex.Dispose()
}
if ($failed) { exit 1 }
