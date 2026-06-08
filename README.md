# 经纬度距离计算器 · 静态站点

WGS84 经纬度两点球面距离（Haversine）+ Esri 卫星地图示意。纯静态，无后端。

## 在线访问（GitHub Pages）

部署完成后，访问地址形如：

`https://<你的GitHub用户名>.github.io/coord-distance-calculator/`

---

## 部署到 GitHub Pages（推荐）

### 1. 准备仓库

在本目录打开 PowerShell：

```powershell
cd "d:\xiaoxinyu\pm-ai-workspace\drafts草稿区\202601事件联动处置\coordinate-distance-calculator-web"
.\deploy-github.ps1
```

脚本会 `git init`、提交当前静态文件。

### 2. 在 GitHub 新建仓库

1. 打开 [GitHub 新建仓库](https://github.com/new)
2. **Repository name**：`coord-distance-calculator`（或自定，Pages 路径会随之变化）
3. **Public**（免费 Pages 需 Public；Private 需 Pro）
4. **不要**勾选 “Add a README”

### 3. 推送代码

把 `YOUR_USER` 换成你的 GitHub 用户名：

```powershell
git remote add origin https://github.com/YOUR_USER/coord-distance-calculator.git
git push -u origin main
```

若 `origin` 已存在，改用：

```powershell
git remote set-url origin https://github.com/YOUR_USER/coord-distance-calculator.git
git push -u origin main
```

### 4. 开启 GitHub Pages

仓库内：**Settings → Pages**

| 项 | 值 |
|----|-----|
| Source | Deploy from a branch |
| Branch | `main` |
| Folder | `/ (root)` |

保存后等待 1～2 分钟，访问：

`https://YOUR_USER.github.io/coord-distance-calculator/`

### 5. 后续更新

改完 `index.html` 或 `vendor/` 后：

```powershell
.\deploy-github.ps1
git push
```

---

## 目录结构

```
coordinate-distance-calculator-web/
├── index.html
├── vendor/leaflet/
├── .nojekyll          # GitHub Pages 需要
├── deploy-github.ps1
└── README.md
```

---

## 本地预览

工作区根目录静态服务（局域网可访问）：

```powershell
cd d:\xiaoxinyu
.\start-static-server.ps1
```

本页 URL：

[http://127.0.0.1:8080/pm-ai-workspace/drafts草稿区/202601事件联动处置/coordinate-distance-calculator-web/index.html](http://127.0.0.1:8080/pm-ai-workspace/drafts草稿区/202601事件联动处置/coordinate-distance-calculator-web/index.html)

---

## 联网说明

| 能力 | 是否需联网 |
|------|------------|
| 距离计算、批量粘贴 | 否 |
| Leaflet 库 | 否（已打包） |
| 卫星地图瓦片 | **是**（Esri） |

---

## 维护

- 开发稿：`../coordinate-distance-calculator.html`
- 发布前请同步到本目录 `index.html` 再 `git push`
