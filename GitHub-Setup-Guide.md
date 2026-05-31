# Git项目初始化与推送到GitHub指南

## 已知GitHub仓库
https://github.com/hongxinshurui/git
仓库地址: git@github.com:hongxinshurui/git.git

## 快速执行步骤

### Windows用户
双击运行 `git-init-complete.bat` 脚本，按照提示完成所有步骤。

### Linux/Mac用户
```bash
chmod +x git-init-complete.sh
./git-init-complete.sh
```

## 手动步骤（如有需要）

### 1. 初始化Git仓库
```bash
git init
```

### 2. 配置用户信息（如果还没有配置）
```bash
git config --global user.name "您的姓名"
git config --global user.email "您的邮箱"
```

### 3. 添加文件到Git
```bash
git add .
```

### 4. 提交更改
```bash
git commit -m "初始提交"
```

### 5. 添加远程仓库
```bash
git remote add origin git@github.com:hongxinshurui/git.git
```

### 6. 推送到GitHub
```bash
git push -u origin master
```

## 注意事项

- 确保您已配置SSH密钥到GitHub账户，否则推送时需要输入用户名和密码
- 如果推送失败，可能需要先运行 `git pull origin master` 获取远程更改
- 推送成功后，您可以在 https://github.com/hongxinshurui/git 查看您的项目