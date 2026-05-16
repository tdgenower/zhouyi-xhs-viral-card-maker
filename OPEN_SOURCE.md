# 开源发布清单

## 推荐仓库信息

Repository name:

```text
zhouyi-xhs-viral-card-maker
```

Description:

```text
Codex skill for turning Zhouyi hexagram pages into Xiaohongshu-ready viral cards, HTML, and PNG exports.
```

Topics:

```text
codex-skills, xiaohongshu, zhouyi, yijing, chinese-content, copywriting, html-to-png
```

License:

```text
MIT
```

Visibility:

```text
Public
```

## 用 GitHub 网页发布

1. 打开 GitHub，点击右上角 `+`，选择 `New repository`。
2. 仓库名填 `zhouyi-xhs-viral-card-maker`。
3. Description 填上面的推荐描述。
4. 选择 `Public`。
5. 不要勾选 `Add a README file`、`.gitignore`、`license`，因为本地已经写好了。
6. 创建仓库后，点击 `uploading an existing file`。
7. 上传这个目录里的所有文件和文件夹。
8. 提交信息写：

```text
Initial release
```

## 用 GitHub Desktop 发布

1. 安装并登录 GitHub Desktop。
2. 选择 `File` -> `Add local repository`。
3. 选择：

```text
C:\Users\k\.codex\skills\zhouyi-xhs-viral-card-maker
```

4. 如果提示不是 git 仓库，选择 `create a repository`。
5. 填写仓库名 `zhouyi-xhs-viral-card-maker`。
6. Commit message 写 `Initial release`。
7. 点击 `Publish repository`，确认是 `Public`。

## 用 Git 命令发布

如果你已经安装 Git CLI，可以在 PowerShell 里运行：

```powershell
cd C:\Users\k\.codex\skills\zhouyi-xhs-viral-card-maker
git init
git add .
git commit -m "Initial release"
git branch -M main
git remote add origin https://github.com/<your-name>/zhouyi-xhs-viral-card-maker.git
git push -u origin main
```

把 `<your-name>` 换成你的 GitHub 用户名。

## 发布前检查

- README 能说明这个 skill 是干什么的。
- LICENSE 已存在。
- `.gitignore` 已存在。
- 不要上传个人素材、未授权书页、账号 cookie、浏览器缓存。
- `输出PNG`、临时渲染目录、Chrome export 目录不需要进仓库。
