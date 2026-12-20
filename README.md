# GameRoomCheck

Can a game fit on your Windows drive while leaving room for updates?
Compare all ready fixed drives in one read-only PowerShell command.
No installation, telemetry or third-party modules.

## Quick start

Extract the archive. Open PowerShell in the extracted folder on Windows
(PowerShell 5.1 or newer). Review the scripts before running them.

    .\GameRoomCheck.ps1 -GameGiB 30 -ReserveGiB 10

With 230 GiB free, a 30 GiB install leaves 200 GiB. The 10 GiB reserve
is a warning threshold. The tool never allocates space.

| Status | Meaning |
| --- | --- |
| Fits | Enough space including the reserve |
| Below reserve | Installation fits but leaves less than the reserve |
| Too small | The estimated installation exceeds free space |

Use the installed size in GiB (1 GiB = 1,073,741,824 bytes).
Download size may differ. Allow extra room for unpacking and patches.
The default install estimate is zero and the default reserve is 10 GiB.
Numbers display to two decimals. Decisions use bytes before rounding.

## Automation

    .\GameRoomCheck.ps1 -GameGiB 30 -Json | ConvertFrom-Json

Free RAM and GPU driver details are optional. If Windows blocks CIM queries,
the script warns and returns null for missing memory or an empty GPU list.
Reports contain drive letters and hardware details. Review before sharing.

## Türkçe

ZIP dosyasını çıkart. Klasörde PowerShell açıp yukarıdaki ilk komutu çalıştır.
GameGiB oyunun kurulu boyutu, ReserveGiB boş kalmasını istediğin alandır.
Fits yeterli alan olduğunu, Below reserve kurulumdan sonra hedefin altında
kalacağını, Too small ise oyunun sığmayacağını gösterir.

## Development

Run .\Tests.ps1 in PowerShell. For bug reports include a minimal example,
expected output and PowerShell version. Keep machine identifiers private.
Contributions should include a test for any changed calculation.

Released under the MIT License.
