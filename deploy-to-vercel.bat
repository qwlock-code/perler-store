@echo off
chcp 65001 >nul
echo ========================================
echo   部署到 Vercel - 云端上线
echo ========================================
echo.

REM 检查 Vercel CLI
echo [1/4] 检查 Vercel CLI...
vercel --version >nul 2>&1
if %errorlevel% neq 0 (
    echo    Vercel CLI 未安装，正在安装...
    call npm install -g vercel
    if %errorlevel% neq 0 (
        echo ❌ Vercel CLI 安装失败
        pause
        exit /b 1
    )
)
echo ✅ Vercel CLI 已就绪
echo.

REM 登录 Vercel
echo [2/4] 登录 Vercel 账号...
echo    如果是首次使用，请在浏览器中完成登录
echo.
call vercel login
echo.

REM 部署
echo [3/4] 开始部署到 Vercel...
echo    这将自动上传代码并创建生产环境
echo.
call vercel --prod
if %errorlevel% neq 0 (
    echo ❌ 部署失败
    pause
    exit /b 1
)
echo.

REM 完成
echo [4/4] 部署完成！
echo.
echo ========================================
echo   🎉 恭喜！您的网站已上线
echo ========================================
echo.
echo    访问地址将在上方显示（类似：https://xxx.vercel.app）
echo.
echo    下一步：
echo    1. 打开上述链接查看您的网站
echo    2. 配置 Stripe 支付（见 README.md）
echo    3. 添加您的产品图片到 public/ 目录
echo    4. 修改 app/page.tsx 中的产品信息
echo.
pause
