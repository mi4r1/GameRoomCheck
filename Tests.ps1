. "$PSScriptRoot\Capacity.ps1"
foreach ($case in @(
    @(230GB,30,10,200,'Fits'),
    @(40GB,30,10,10,'Fits'),
    @(30GB,30,10,0,'Below reserve'),
    @(29GB,30,0,-1,'Too small'),
    @(3GB,1.5,1.5,1.5,'Fits'),
    @((40GB-1),30,10,10,'Below reserve')
)) {
    $result = Get-Capacity 'X' $case[0] $case[1] $case[2]
    if ($result.AfterGiB -ne $case[3] -or $result.Status -ne $case[4]) {
        throw "Failed case $case"
    }
}
'6 capacity tests passed'
