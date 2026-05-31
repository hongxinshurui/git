#!/bin/bash

# 将文件夹初始化为git项目并推送到GitHub的详细脚本

echo "步骤1: 检查git是否已安装"
git --version
if [ $? -ne 0 ]; then
    echo "Git未安装，请先安装Git"
    echo "Ubuntu/Debian: sudo apt-get install git"
    echo "CentOS/RHEL: sudo yum install git"
    echo "MacOS: brew install git"
    exit 1
fi

echo "步骤2: 初始化git仓库"
git init

echo "步骤3: 配置git用户信息（如果还没有配置）"
# 以下命令会提示您输入用户名和邮箱，请执行这些命令：
# git config --global user.name "您的姓名"
# git config --global user.email "您的邮箱"

echo "步骤4: 添加所有文件到git暂存区"
git add .

echo "步骤5: 提交更改"
read -p "请输入提交信息: " commit_message
git commit -m "$commit_message"

echo "步骤6: 在GitHub上创建新仓库"
echo "请访问 https://github.com/new 创建一个新的仓库"
echo "仓库名称可以是: $(basename $(pwd))"
echo "不要初始化README，因为我们已经有了代码"

echo "步骤7: 添加远程仓库"
echo "创建GitHub仓库后，复制仓库URL并替换下面的YOUR_USERNAME和YOUR_REPO_NAME"
read -p "请输入GitHub仓库URL (例如: https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git): " repo_url
git remote add origin "$repo_url"

echo "步骤8: 推送到GitHub"
git push -u origin master

echo "Git项目已成功推送到GitHub！"
echo "您可以通过 https://github.com/YOUR_USERNAME/YOUR_REPO_NAME 访问您的仓库"