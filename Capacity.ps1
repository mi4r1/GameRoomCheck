function Get-Capacity {
    param([string]$Drive,[long]$Available,[double]$Install,[double]$Reserve)
    $after = $Available - [math]::Ceiling($Install * 1GB)
    $margin = $after - [math]::Ceiling($Reserve * 1GB)
    $status = if ($after -lt 0) { 'Too small' }
              elseif ($margin -lt 0) { 'Below reserve' }
              else { 'Fits' }
    [pscustomobject]@{
        Drive=$Drive
        FreeGiB=[math]::Round($Available/1GB,2)
        AfterGiB=[math]::Round($after/1GB,2)
        Status=$status
    }
}
