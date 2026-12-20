param([ValidateRange(0,100000)][double]$GameGiB=0,
      [ValidateRange(0,100000)][double]$ReserveGiB=10,
      [switch]$Json)
$ErrorActionPreference='Stop'
. "$PSScriptRoot\Capacity.ps1"
$disks = @(foreach ($disk in [IO.DriveInfo]::GetDrives()) {
    if ($disk.DriveType -eq 'Fixed' -and $disk.IsReady) {
        Get-Capacity $disk.Name $disk.AvailableFreeSpace $GameGiB $ReserveGiB
    }
})
$memory = $null
$graphics = @()
try {
    $os = Get-CimInstance Win32_OperatingSystem -ErrorAction Stop
    $memory = [math]::Round($os.FreePhysicalMemory/1MB,2)
} catch { Write-Warning 'Free RAM unavailable' }
try {
    $graphics = @(Get-CimInstance Win32_VideoController -ErrorAction Stop |
        Select-Object Name,DriverVersion)
} catch { Write-Warning 'GPU details unavailable' }
$report = [pscustomobject]@{
    GameGiB=$GameGiB
    ReserveGiB=$ReserveGiB
    Drives=$disks
    FreeRamGiB=$memory
    Graphics=$graphics
}
if ($Json) { $report | ConvertTo-Json -Depth 4 }
else {
    "GameRoomCheck | Install: $GameGiB GiB | Reserve: $ReserveGiB GiB"
    $disks | Format-Table -AutoSize
    "Free RAM (GiB): $memory"
    $graphics | Format-Table -AutoSize
}
