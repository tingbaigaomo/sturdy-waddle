Write-Host "=== 开始清理C盘垃圾 ==="
Write-Host ""

# 1. 清空用户临时文件
Write-Host "[1/5] 清理用户临时文件..."
Get-ChildItem -Path $env:TEMP -Recurse -Force -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
Write-Host "  完成"

# 2. 清空Windows临时文件
Write-Host "[2/5] 清理Windows临时文件..."
Get-ChildItem -Path "C:\Windows\Temp" -Recurse -Force -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
Write-Host "  完成"

# 3. 清空Prefetch预读
Write-Host "[3/5] 清理Prefetch预读文件..."
Get-ChildItem -Path "C:\Windows\Prefetch" -Recurse -Force -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
Write-Host "  完成"

# 4. 清理Edge浏览器缓存
Write-Host "[4/5] 清理Edge浏览器缓存..."
$edgeCache = "$env:LOCALAPPDATA\Microsoft\Edge\User Data\Default\Cache"
if (Test-Path $edgeCache) {
    Get-ChildItem -Path $edgeCache -Recurse -Force -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
    Write-Host "  完成"
} else {
    Write-Host "  未找到Edge缓存目录"
}

# 5. 清理Chrome浏览器缓存
Write-Host "[5/5] 清理Chrome浏览器缓存..."
$chromeCache = "$env:LOCALAPPDATA\Google\Chrome\User Data\Default\Cache"
if (Test-Path $chromeCache) {
    Get-ChildItem -Path $chromeCache -Recurse -Force -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
    Write-Host "  完成"
} else {
    Write-Host "  未找到Chrome缓存目录"
}

Write-Host ""
Write-Host "=== 基础清理完成 ==="
Write-Host ""
Write-Host "手动建议清理项："
Write-Host "  1. 微信文件 (12.36GB): 检查 ~\Documents\xwechat_files，可删除旧聊天文件"
Write-Host "  2. 下载文件夹 (4.62GB): 清理 ~\Downloads 中不需要的文件"
Write-Host "  3. 回收站: 右键回收站 -> 清空回收站"
Write-Host "  4. Windows磁盘清理: 运行 cleanmgr.exe"
