$tempSize = (Get-ChildItem -Path $env:TEMP -Recurse -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
$winTempSize = (Get-ChildItem -Path "C:\Windows\Temp" -Recurse -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
$prefetchSize = (Get-ChildItem -Path "C:\Windows\Prefetch" -Recurse -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
$recycleSize = (Get-ChildItem -Path "C:\`$Recycle.Bin" -Recurse -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum

Write-Host "=== C盘垃圾文件分析 ==="
Write-Host ""
Write-Host "用户临时文件 (Temp):     " ([math]::Round($tempSize/1MB, 2)) "MB"
Write-Host "Windows临时文件 (Temp):   " ([math]::Round($winTempSize/1MB, 2)) "MB"
Write-Host "Prefetch预读文件:         " ([math]::Round($prefetchSize/1MB, 2)) "MB"
Write-Host "回收站:                   " ([math]::Round($recycleSize/1MB, 2)) "MB"

Write-Host ""
Write-Host "--- 可清理的Windows更新缓存 ---"
$updateSize = (Get-ChildItem -Path "C:\Windows\SoftwareDistribution\Download" -Recurse -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
Write-Host "Windows更新下载缓存:     " ([math]::Round($updateSize/1MB, 2)) "MB"

Write-Host ""
Write-Host "--- 浏览器缓存 ---"
$edgeCache = (Get-ChildItem -Path "$env:LOCALAPPDATA\Microsoft\Edge\User Data\Default\Cache" -Recurse -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
Write-Host "Edge浏览器缓存:           " ([math]::Round($edgeCache/1MB, 2)) "MB"

$chromeCache = (Get-ChildItem -Path "$env:LOCALAPPDATA\Google\Chrome\User Data\Default\Cache" -Recurse -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
Write-Host "Chrome浏览器缓存:         " ([math]::Round($chromeCache/1MB, 2)) "MB"

Write-Host ""
Write-Host "--- 大文件夹TOP 10 (C:\Users\<user>\) ---"
Get-ChildItem -Path $env:USERPROFILE -Directory -ErrorAction SilentlyContinue |
    ForEach-Object {
        $size = (Get-ChildItem -Path $_.FullName -Recurse -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
        [PSCustomObject]@{ Name = $_.Name; SizeMB = [math]::Round($size/1MB, 2) }
    } | Sort-Object SizeMB -Descending | Select-Object -First 10 | Format-Table -AutoSize
