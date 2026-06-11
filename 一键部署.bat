@echo off
chcp 65001 >nul
cd /d "D:\Personal\Desktop\淘宝每日数据"

echo ========================================
echo    部署 share.html 到 GitHub Pages
echo ========================================
echo.

:: Stage share.html
git add share.html

:: Check if there are staged changes
git diff --cached --quiet
if %errorlevel% equ 0 (
    echo 没有检测到变更，无需部署。
    echo.
    pause
    exit /b 0
)

:: Commit and push
git commit -m "更新分享数据 %date:~0,10% %time:~0,8%"
git push origin main

if %errorlevel% neq 0 (
    echo.
    echo 推送失败！请确认：
    echo   1. 已创建 GitHub 仓库
    echo   2. 已设置远程地址: git remote add origin https://github.com/你的用户名/仓库名.git
    echo   3. 网络连接正常
    echo.
    pause
    exit /b 1
)

echo.
echo 部署完成！分享地址见 GitHub Pages URL
echo （通常为 https://用户名.github.io/仓库名/share.html）
echo.
pause
