@echo off
chcp 65001 >nul
echo ========================================
echo   Perler 拼豆商店 - Vercel 一键部署
echo ========================================
echo.

REM 检查 Node.js
echo [1/5] 检查 Node.js 环境...
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ 错误：未检测到 Node.js，请先安装 https://nodejs.org
    pause
    exit /b1
)
echo ✅ Node.js 已安装
echo.

REM 安装依赖
echo [2/5] 安装项目依赖...
echo    这可能需要2-5 分钟，请耐心等待...
call npm install --registry=https://registry.npmmirror.com
if %errorlevel% neq 0 (
    echo ❌ 依赖安装失败，请检查网络连接
    pause
    exit /b 1
)
echo ✅ 依赖安装完成
echo.

REM 本地开发测试
echo [3/5] 启动本地开发服务器...
echo    服务器将在 http://localhost:3000 启动
echo    按 Ctrl+C 可停止服务器
echo.
echo    💡 提示：查看效果后，继续执行下一步部署到 Vercel
echo.
start http://localhost:3000
call npm run dev

pause
