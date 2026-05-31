#!/bin/bash

# Git项目初始化与推送到GitHub的脚本
# GitHub仓库: git@github.com:hongxinshurui/git.git

echo "========================================"
echo "Git项目初始化与GitHub推送脚本"
echo "GitHub仓库: git@github.com:hongxinshurui/git.git"
echo "========================================"
echo ""

echo "步骤1: 检查Git是否已安装"
git --version
if [ $? -ne 0 ]; then
    echo "Git未安装，请先安装Git"
    echo "Ubuntu/Debian: sudo apt-get install git"
    echo "CentOS/RHEL: sudo yum install git"
    echo "MacOS: brew install git"
    exit 1
fi

echo ""
echo "步骤2: 初始化Git仓库"
git init

echo ""
echo "步骤3: 配置Git用户信息"
if ! git config --global user.name > /dev/null 2>&1; then
    echo "请配置Git用户信息:"
    read -p "请输入您的用户名: " git_username
    git config --global user.name "$git_username"
    read -p "请输入您的邮箱: " git_email
    git config --global user.email "$git_email"
    echo "Git用户信息已配置"
fi

echo ""
echo "步骤4: 添加所有文件到git暂存区"
git add .

echo ""
echo "步骤5: 提交更改"
read -p "请输入提交信息: " commit_message
git commit -m "$commit_message"

echo ""
echo "步骤6: 添加远程仓库"
git remote add origin git@github.com:hongxinshurui/git.git

echo ""
echo "步骤7: 推送到GitHub"
git push -u origin master

echo ""
echo "========================================"
echo "恭喜！Git项目已成功推送到GitHub！"
echo "========================================"
echo "您可以通过以下链接访问您的仓库:"
echo "https://github.com/hongxinshurui/git"
echo "========================================"