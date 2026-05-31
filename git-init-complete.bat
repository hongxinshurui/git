@echo off
chcp 65001
echo ========================================
echo Git项目初始化与GitHub推送脚本
echo 已提供GitHub仓库: git@github.com:hongxinshurui/git.git
echo ========================================
echo.

echo 步骤1: 检查Git是否已安装
git --version
if %errorlevel% neq 0 (
    echo Git未安装，请先安装Git
    echo 下载地址: https://git-scm.com/download/win
    pause
    exit /b 1
)

echo.
echo 步骤2: 初始化Git仓库
git init

echo.
echo 步骤3: 配置Git用户信息
echo 如果您还没有配置Git用户信息，请运行以下命令:
echo git config --global user.name "您的姓名"
echo git config --global user.email "您的邮箱"

echo.
echo 步骤4: 添加所有文件到Git
git add .

echo.
echo 步骤5: 提交更改
set /p commit_message=请输入提交信息:
git commit -m "%commit_message%"

echo.
echo 步骤6: 添加远程仓库
git remote add origin git@github.com:hongxinshurui/git.git

echo.
echo 步骤7: 推送到GitHub
git push -u origin master

echo.
echo ========================================
echo 恭喜！Git项目已成功推送到GitHub！
echo ========================================
echo 您可以通过以下链接访问您的仓库:
echo https://github.com/hongxinshurui/git
pause