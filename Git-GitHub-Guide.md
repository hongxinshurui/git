# Git项目初始化与推送到GitHub指南

## 手动步骤（无需脚本）

如果您想手动执行，请按照以下步骤操作：

### 1. 初始化Git仓库
```bash
git init
```

### 2. 配置用户信息（首次使用时）
```bash
git config --global user.name "您的姓名"
git config --global user.email "您的邮箱"
```

### 3. 添加文件到Git
```bash
git add .
# 或者添加特定文件
git add 文件名
```

### 4. 提交更改
```bash
git commit -m "初始提交"
```

### 5. 创建GitHub仓库
1. 访问 https://github.com/new
2. 点击 "New repository"
3. 输入仓库名称
4. 不要选择 "Add a README file"（因为我们已有代码）
5. 点击 "Create repository"

### 6. 添加远程仓库
```bash
git remote add origin https://github.com/您的用户名/您的仓库名.git
```

### 7. 推送到GitHub
```bash
git push -u origin master
```

## 使用脚本

如果您想使用自动脚本：

### Windows用户
1. 双击运行 `git-init-windows.bat`
2. 按照提示操作

### Linux/Mac用户
```bash
chmod +x git-init-script.sh
./git-init-script.sh
```

## 常见问题

1. **Git未安装**：请从 https://git-scm.com/download/win 下载安装
2. **权限问题**：确保GitHub仓库访问权限正确
3. **认证问题**：如果需要认证，可使用GitHub个人访问令牌

## 注意事项

- 确保您的文件夹中有需要提交的文件
- 如果文件已被Git跟踪过，可能需要先取消跟踪
- 推送前确保GitHub网络连接正常