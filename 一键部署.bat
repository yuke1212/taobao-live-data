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
    echo 推送失败！请检查网络连接。
    echo.
    pause
    exit /b 1
)

echo.
echo ========================================
echo  部署完成！
echo.
echo  分享地址:
echo  https://yuke1212.github.io/taobao-live-data/share.html
echo ========================================
echo.
pause
